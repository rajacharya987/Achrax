#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/efi.h>
#include <linux/slab.h>

MODULE_LICENSE("GPL");

/* Minimal UEFI variable read bridge (kernel-space), full ops deferred to userspace */

static int read_efi_var(const efi_char16_t *name, const efi_guid_t *vendor, void **data, unsigned long *data_size)
{
	unsigned long size = 0;
	efi_status_t status;
	void *buffer = NULL;

	status = efivar_get(vendor, name, NULL, &size, NULL);
	if (status != EFI_BUFFER_TOO_SMALL)
		return -EINVAL;

	buffer = kmalloc(size, GFP_KERNEL);
	if (!buffer)
		return -ENOMEM;

	status = efivar_get(vendor, name, NULL, &size, buffer);
	if (status != EFI_SUCCESS) {
		kfree(buffer);
		return -EIO;
	}
	*data = buffer;
	*data_size = size;
	return 0;
}

static int __init bios_iface_init(void)
{
	pr_info("achrax: bios iface loaded (EFI var bridge)\n");
	return 0;
}

static void __exit bios_iface_exit(void)
{
	pr_info("achrax: bios iface unloaded\n");
}

module_init(bios_iface_init);
module_exit(bios_iface_exit);



