obj-m += achrax_core.o hardware_control.o

KDIR ?= /lib/modules/$(shell uname -r)/build
PWD  := $(shell pwd)

all:
	$(MAKE) -C $(KDIR) M=$(PWD) modules

clean:
	$(MAKE) -C $(KDIR) M=$(PWD) clean

help:
	@echo "Build with: make"
	@echo "Clean with: make clean"
	@echo "Install module: sudo insmod achrax_core.ko"
	@echo "Remove module: sudo rmmod achrax_core"


