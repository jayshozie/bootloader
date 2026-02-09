AS = as
LD = ld
QEMU = qemu-system-x86_64 2>/dev/null

SRC_DIR = src
BUILD_DIR = build
BIN_DIR = release

BOOT_SRC = $(SRC_DIR)/bootloader.asm
BOOT_OBJ = $(BUILD_DIR)/bootloader.o
BOOT_BIN = $(BIN_DIR)/boot.bin

ASFLAGS =
# --oformat binary: Raw binary output (no ELF/PE headers)
# -Ttext 0x7c00:    Offset memory references to BIOS boot address
# -e init:          Entry point symbol
LDFLAGS = --oformat binary -Ttext 0x7c00 -e init

do: dirs $(BOOT_BIN)

# $@ = The target (release/boot.bin)
# $< = The first dependency (build/bootloader.o)
$(BOOT_BIN): $(BOOT_OBJ)
	$(LD) $(LDFLAGS) -o $@ $<

# $@ = build/bootloader.o
# $< = src/bootloader.asm
$(BOOT_OBJ): $(BOOT_SRC)
	$(AS) $(ASFLAGS) -o $@ $<

dirs:
	mkdir -p $(BUILD_DIR)
	mkdir -p $(BIN_DIR)

clean:
	rm -rf $(BUILD_DIR) $(BIN_DIR)

run: $(BOOT_BIN)
	$(QEMU) $(BOOT_BIN)

.PHONY: do clean dirs run
