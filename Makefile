# ChatGPT
LEGI_WORK ?= /data/legi
SHELL := /bin/bash
.SHELLFLAGS := -eo pipefail -c

.PHONY: json
json:
	mkdir -p out
	sqlite3 -bail -readonly -json "$(LEGI_WORK)/legi.sqlite" < src/ceseda.sql | jq -e 'map(.chemin |= fromjson) | select(length > 0)' > out/ceseda.json.tmp
	mv out/ceseda.json.tmp out/ceseda.json

.PHONY: deck
deck: out/ceseda.csv

out/ceseda.csv: out/ceseda.json src/deck.jq
	jq -er -f src/deck.jq $< > $@.tmp
	mv $@.tmp $@
