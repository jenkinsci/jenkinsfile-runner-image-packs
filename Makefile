# Builds the images and smoke tests each of them by running its demo Pipeline.
# The maven pack is not included, it has its own Makefile.
PACKS = java nodejs php python
IMAGE = jenkins4eval/jenkinsfile-runner

BUILDS = $(addprefix build-,$(PACKS))
TESTS = $(addprefix test-,$(PACKS))

.PHONY: all build test $(BUILDS) $(TESTS)

all: test

build: $(BUILDS)

test: $(TESTS)

$(BUILDS): build-%:
	docker build --pull -t $(IMAGE):$* $*

$(TESTS): test-%: build-%
	docker run --rm -v "$(CURDIR)/$*/demo:/workspace" $(IMAGE):$*
