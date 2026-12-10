# Build this application:
#
#   make                         native build (host OS + CPU)
#   make OS=linux ARCH=arm64     cross-build (uses aarch64-linux-gnu-as/ld)
#   make OS=linux ARCH=x86_64
#   make OS=darwin ARCH=arm64    macOS on Apple Silicon (needs Xcode CLT)
#
# Output: bin/ingot-<os>-<arch>. Override the tools with AS=, LD= or CROSS=.
# The framework comes from vendor/ (./anvil framework:install), or from any
# checkout: FRAMEWORK=../framework make

FRAMEWORK ?= vendor/ingot/framework
ifeq ($(wildcard $(FRAMEWORK)/framework.mk),)
  $(error No framework at '$(FRAMEWORK)'. Run ./anvil framework:install, or set FRAMEWORK=../framework)
endif
include $(FRAMEWORK)/framework.mk

test: $(BIN)
	tests/smoke.sh $(BIN)

.PHONY: test
