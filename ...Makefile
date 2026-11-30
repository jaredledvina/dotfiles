# Hooks run by https://github.com/akerl/... (not symlinked into $HOME)
.PHONY: update install

# `...` updates submodules non-recursively; prezto has nested ones (e.g. pure)
update:
	git submodule sync --recursive
	git submodule update --init --recursive

install:
	@true
