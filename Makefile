PYTHON ?= python

.PHONY: disk test asm-list clean

disk: build/blank.dsk

test:
	$(PYTHON) -m pytest

asm-list:
	powershell -NoProfile -Command "Get-ChildItem asm -Recurse -File | Select-Object FullName"

asm-build:
	powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-asm.ps1

build:
	mkdir build

build/blank.dsk: build
	$(PYTHON) tools/mkfs.py $@

clean:
	-rmdir /s /q build
