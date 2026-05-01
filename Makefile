obj-m += simple_module.o

KDIR := /lib/modules/$(shell uname -r)/build
SRC  := $(PWD)
OUT  := $(PWD)

all:
	mkdir -p $(OUT)
	$(MAKE) -C $(KDIR) M=$(OUT) src=$(SRC) modules

clean:
	$(MAKE) -C $(KDIR) M=$(OUT) clean
