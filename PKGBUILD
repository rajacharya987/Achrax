pkgname=achrax
pkgver=0.1.0
pkgrel=1
pkgdesc="Achrax OS kernel AI module and userspace daemon (prototype)"
arch=('x86_64')
license=('Apache')
depends=('python' 'btrfs-progs')
makedepends=('linux-headers' 'base-devel')
source=()
sha256sums=()

build() {
  cd "$srcdir"
  make -C /home/dedsec/Downloads/kernel
}

package() {
  install -Dm644 /home/dedsec/Downloads/kernel/achrax_core.ko "$pkgdir/usr/lib/modules/$(uname -r)/extra/achrax_core.ko"
  install -Dm755 /home/dedsec/Downloads/kernel/user/achraxd "$pkgdir/usr/bin/achraxd"
  install -Dm755 /home/dedsec/Downloads/kernel/user/achraxctl "$pkgdir/usr/bin/achraxctl"
  install -Dm644 /home/dedsec/Downloads/kernel/user/achraxd.service "$pkgdir/usr/lib/systemd/system/achraxd.service"
  install -Dm644 /home/dedsec/Downloads/kernel/config/devices.yaml "$pkgdir/etc/achrax/devices.yaml"
  install -Dm644 /home/dedsec/Downloads/kernel/config/network.ini "$pkgdir/etc/achrax/network.ini"
}

