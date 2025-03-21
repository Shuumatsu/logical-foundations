.DEFAULT_GOAL := all
.DELETE_ON_ERROR:

.PHONY: all clean build
all clean: build

%.vo: build
	@:

build: CoqMakefile
ifneq ($(filter clean,$(MAKECMDGOALS)),)
	$(MAKE) --no-print-directory -f $< cleanall
endif
ifeq ($(filter-out clean,$(or $(MAKECMDGOALS),all)),)
	$(RM) CoqMakefile CoqMakefile.conf
else
	$(MAKE) --no-print-directory -f $< $(filter all %.vo,$(MAKECMDGOALS))
endif

CoqMakefile: Makefile _CoqProject
	rocq makefile -f _CoqProject -o $@
