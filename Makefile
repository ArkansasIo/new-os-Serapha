PYTHON ?= python

.PHONY: disk test asm-list clean

disk: build/blank.dsk

test:
	$(PYTHON) -m pytest

asm-list:
	powershell -NoProfile -Command "Get-ChildItem asm -Recurse -File | Select-Object FullName"

asm-build:
	powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-asm.ps1

system-image:
	powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-system-image.ps1

my-binaries:
	powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-my-binaries.ps1

run-hello:
	node tools/run-com.js my-binaries/programs/hello.com

run-echo:
	node tools/run-com.js my-binaries/programs/echo.com A

exe-hello:
	powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-exe-from-asm.ps1 -Source examples/hello.asm -Name hello

ui-preview:
	powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-ui-preview.ps1

all-local: asm-build my-binaries system-image ui-preview

file-index:
	powershell -NoProfile -ExecutionPolicy Bypass -File tools/write-file-index.ps1

build:
	mkdir build

build/blank.dsk: build
	$(PYTHON) tools/mkfs.py $@

clean:
	-rmdir /s /q build
