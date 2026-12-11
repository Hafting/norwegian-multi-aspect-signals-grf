NMLC = nmlc

PNGS = gfx/light-generic.png gfx/light-norwegian.png gfx/light-combined.png gfx/shunt.png gfx/hovedsignal.png gfx/forenkla.png gfx/forsignal.png gfx/planovergangsignal.png gfx/forsignal-planovergang.png gfx/dobbeltsignal.png gfx/dobbelt_enveis.png gfx/dvergsignal.png gfx/hoved_dverg.png

.PHONY: bundle

norwegian-multi-aspect-signals.grf: norwegian-multi-aspect-signals.nml $(PNGS)
	$(NMLC) norwegian-multi-aspect-signals.nml --nfo=norwegian-multi-aspect-signals.nfo --grf=norwegian-multi-aspect-signals.grf

%.png : %.svg
	inkscape $< --export-filename=$@ --export-height=996

bundle: norwegian-multi-aspect-signals.grf
	mkdir -p norwegian-multi-aspect-signals
	cp norwegian-multi-aspect-signals.grf norwegian-multi-aspect-signals
	cp README.md norwegian-multi-aspect-signals/readme.txt
	cp LICENSE norwegian-multi-aspect-signals/license.txt
	cp changelog.md norwegian-multi-aspect-signals/changelog.txt
	tar cvf norwegian-multi-aspect-signals.tar norwegian-multi-aspect-signals
