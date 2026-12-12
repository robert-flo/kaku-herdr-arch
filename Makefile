.PHONY: build srcinfo test clean

build:
	makepkg --cleanbuild --force --noconfirm

srcinfo:
	makepkg --printsrcinfo > .SRCINFO

test:
	bash tests/test-contrato-empaquetado.sh

clean:
	rm -rf src pkg *.pkg.tar.zst *.tar.gz
