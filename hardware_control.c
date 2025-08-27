#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/fs.h>
#include <linux/uaccess.h>
#include <linux/device.h>

MODULE_LICENSE("GPL");

static struct class *achrax_class;
static struct device *achrax_dev;

static ssize_t wifi_disable_store(struct device *dev, struct device_attribute *attr, const char *buf, size_t count)
{
	/* Placeholder: parse buf and toggle via rfkill/sysfs in userspace helper */
	pr_info("achrax: request to change WiFi state: %*pE\n", (int)count, buf);
	return count;
}

static DEVICE_ATTR_WO(wifi_disable);

static int __init hardware_control_init(void)
{
	achrax_class = class_create("achrax");
	if (IS_ERR(achrax_class))
		return PTR_ERR(achrax_class);
	achrax_dev = device_create(achrax_class, NULL, 0, NULL, "control");
	if (IS_ERR(achrax_dev)) {
		class_destroy(achrax_class);
		return PTR_ERR(achrax_dev);
	}
	if (device_create_file(achrax_dev, &dev_attr_wifi_disable)) {
		device_destroy(achrax_class, 0);
		class_destroy(achrax_class);
		return -EINVAL;
	}
	return 0;
}

static void __exit hardware_control_exit(void)
{
	device_remove_file(achrax_dev, &dev_attr_wifi_disable);
	device_destroy(achrax_class, 0);
	class_destroy(achrax_class);
}

module_init(hardware_control_init);
module_exit(hardware_control_exit);


