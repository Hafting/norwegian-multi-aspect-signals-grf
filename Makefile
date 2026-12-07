NMLC = nmlc

PNGS = gfx/light-generic.png gfx/light-norwegian.png gfx/light-combined.png gfx/shunt.png gfx/hovedsignal.png gfx/forenkla.png

.PHONY: bundle

norwegian-multi-aspect-signals.grf: norwegian-multi-aspect-signals.nml $(PNGS)
	$(NMLC) norwegian-multi-aspect-signals.nml --nfo=norwegian-multi-aspect-signals.nfo --grf=norwegian-multi-aspect-signals.grf

gfx/hovedsignal.png: gfx/hovedsignal.svg
	inkscape gfx/hovedsignal.svg --export-filename=gfx/hovedsignal.png --export-height=996

gfx/forenkla.png: gfx/forenkla.svg
	inkscape gfx/forenkla.svg --export-filename=gfx/forenkla.png --export-height=996


bundle: norwegian-multi-aspect-signals.grf
	mkdir -p norwegian-multi-aspect-signals
	cp norwegian-multi-aspect-signals.grf norwegian-multi-aspect-signals
	cp README.md norwegian-multi-aspect-signals/readme.txt
	cp LICENSE norwegian-multi-aspect-signals/license.txt
	cp changelog.md norwegian-multi-aspect-signals/changelog.txt
	tar cvf norwegian-multi-aspect-signals.tar norwegian-multi-aspect-signals
