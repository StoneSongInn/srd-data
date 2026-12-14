# make lint    check the data with Tome's own linter
# make test    the same check: a file that passes loads in Tome
# make dist    dist/: the file a release publishes
#
# The linter comes from the commit of Tome below, downloaded to build/. To use
# a copy you already have: make lint TOME=../tome

DATA     := srd-5.2.1.jsonl
TOME_REF := 0ef48d3458a030f1cff2a2844c0c54a6e9328666# main on 2026-12-13
TOME     ?= build/tome-$(TOME_REF)

.PHONY: lint test dist

lint: $(TOME)/scripts/lint-data.js
	node $< $(DATA)

test: lint

dist: lint
	rm -rf dist
	mkdir dist
	cp $(DATA) dist/

build/tome-$(TOME_REF)/scripts/lint-data.js:
	rm -rf build/tome-$(TOME_REF)
	git init -q build/tome-$(TOME_REF)
	git -C build/tome-$(TOME_REF) fetch -q --depth 1 https://github.com/StoneSongInn/tome.git $(TOME_REF)
	git -C build/tome-$(TOME_REF) checkout -q FETCH_HEAD
