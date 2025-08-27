#include <linux/init.h>
#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/kthread.h>
#include <linux/delay.h>
#include <linux/kmsg_dump.h>
#include <linux/netlink.h>
#include <linux/jiffies.h>
#include <linux/spinlock.h>
#include <net/sock.h>

MODULE_LICENSE("GPL");
MODULE_AUTHOR("Achrax Project");
MODULE_DESCRIPTION("Achrax Core: Kernel-resident AI agent skeleton");
MODULE_VERSION("0.1");

#define ACHRAX_NETLINK 31

static struct task_struct *achrax_thread;
static struct sock *nl_sk;
static spinlock_t rl_lock;
static unsigned long window_start;
static unsigned int window_count;
static unsigned int window_quota = 10;
static unsigned long window_ms = 5000;

static int achrax_nl_send(const char *msg)
{
	struct sk_buff *skb;
	struct nlmsghdr *nlh;
	int msg_size = strlen(msg) + 1;

	skb = nlmsg_new(msg_size, GFP_KERNEL);
	if (!skb)
		return -ENOMEM;

	nlh = nlmsg_put(skb, 0, 0, NLMSG_DONE, msg_size, 0);
	if (!nlh) {
		kfree_skb(skb);
		return -ENOMEM;
	}
	memcpy(nlmsg_data(nlh), msg, msg_size);

	netlink_broadcast(nl_sk, skb, 0, 0, GFP_KERNEL);
	return 0;
}

static void achrax_nl_recv(struct sk_buff *skb)
{
	struct nlmsghdr *nlh;
	char *cmd;
	const struct scm_creds *creds = &NETLINK_CB(skb).creds;
	unsigned long now = jiffies;
	unsigned long ms_elapsed;

	nlh = (struct nlmsghdr *)skb->data;
	cmd = (char *)nlmsg_data(nlh);

	if (creds->uid.val != 0) {
		pr_warn("achrax: ignoring non-root netlink msg (uid=%u)\n", creds->uid.val);
		return;
	}

	spin_lock(&rl_lock);
	ms_elapsed = jiffies_to_msecs(now - window_start);
	if (ms_elapsed > window_ms) {
		window_start = now;
		window_count = 0;
	}
	if (window_count >= window_quota) {
		spin_unlock(&rl_lock);
		pr_warn("achrax: rate-limit exceeded; dropping msg\n");
		return;
	}
	window_count++;
	spin_unlock(&rl_lock);

	pr_info("achrax: received cmd: %s\n", cmd);
	achrax_nl_send("ack");
}

static int achrax_thread_fn(void *data)
{
	while (!kthread_should_stop()) {
		pr_debug("achrax: heartbeat\n");
		msleep(5000);
	}
	return 0;
}

static void achrax_kmsg_callback(struct kmsg_dumper *dumper,
                 struct kmsg_dump_detail *detail)
{
    /* Placeholder: we could tail logs and emit summaries via netlink */
}

static struct kmsg_dumper achrax_dumper = {
    .dump = achrax_kmsg_callback,
};

static int __init achrax_init(void)
{
	struct netlink_kernel_cfg cfg = {
		.input = achrax_nl_recv,
	};

	pr_info("achrax: init\n");
	spin_lock_init(&rl_lock);
	window_start = jiffies;
	window_count = 0;
    kmsg_dump_register(&achrax_dumper);
	nl_sk = netlink_kernel_create(&init_net, ACHRAX_NETLINK, &cfg);
	if (!nl_sk) {
		pr_err("achrax: netlink create failed\n");
		return -ENOMEM;
	}

	achrax_thread = kthread_run(achrax_thread_fn, NULL, "achrax_core");
	if (IS_ERR(achrax_thread)) {
		netlink_kernel_release(nl_sk);
		return PTR_ERR(achrax_thread);
	}
	return 0;
}

static void __exit achrax_exit(void)
{
	if (achrax_thread)
		kthread_stop(achrax_thread);
	if (nl_sk)
		netlink_kernel_release(nl_sk);
    kmsg_dump_unregister(&achrax_dumper);
	pr_info("achrax: exit\n");
}

module_init(achrax_init);
module_exit(achrax_exit);


