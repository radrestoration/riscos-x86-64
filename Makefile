# Publishes the x86-64 USB image. The image is built in riscos-linux (make image-x86_64); nothing is built from source here.
.DEFAULT_GOAL := zip

-include tools.cfg
tilde = $(patsubst ~%,$(HOME)%,$(1))
RAD_TOOLS ?= $(firstword $(wildcard ../tools/rad-tools ../rad-tools $(HOME)/retro/tools/rad-tools))
override RAD_TOOLS := $(call tilde,$(RAD_TOOLS))
RISCOS_LINUX ?= ../riscos-linux
override RISCOS_LINUX := $(call tilde,$(RISCOS_LINUX))

SOURCE_IMG := $(abspath $(RISCOS_LINUX)/out/x86_64/build/riscos-x86_64.img)
USB_IMG := $(CURDIR)/build/riscos-x86_64-usb.img
ZIP_FILE := build/riscos-x86_64-usb.zip

RELEASE_NAME := RISC-OS-x86-64
RELEASE_ZIPS := $(ZIP_FILE)
-include $(RAD_TOOLS)/mk/port.mk
ifndef RAD_PORT_MK
release publish check-release:
	@echo "$@: needs rad-tools (RAD_TOOLS=/path/to/rad-tools, or in tools.cfg)" >&2; exit 1
endif

.PHONY: zip clean

zip: $(ZIP_FILE)

# DEV_TOOLS=0: images/finish-usb.sh takes out the development login (sshd at boot, root's known password)
$(ZIP_FILE): $(SOURCE_IMG) $(RISCOS_LINUX)/images/finish-usb.sh
	mkdir -p build
	rm -f $@
	$(MAKE) -C $(RISCOS_LINUX) image-usb DEV_TOOLS=0 X86_IMG=$(SOURCE_IMG) X86_USB_IMG=$(USB_IMG)
	zip -q -j $@ $(USB_IMG)
	rm -f $(USB_IMG)

$(SOURCE_IMG):
	@echo "no image at $@: run 'make image-x86_64' in riscos-linux first" >&2; exit 1

clean:
	rm -rf build
