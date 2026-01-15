lvd.hex:	lvd.c adc.rel kbd.rel dsp.rel flmem.rel
	sdcc -o lvd.hex lvd.c adc.rel kbd.rel dsp.rel flmem.rel

adc.rel:	adc.c lvd.h adc.h
	sdcc -c adc.c

kbd.rel:	kbd.c lvd.h kbd.h
	sdcc -c kbd.c

dsp.rel:	dsp.c lvd.h dsp.h
	sdcc -c dsp.c

flmem.rel:	flmem.c flmem.h
	sdcc -c flmem.c
