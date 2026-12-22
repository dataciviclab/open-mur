# open-uni — Intelligence sulle università italiane
TOOLKIT = toolkit
PYTHON ?= python

# Selezione anni: vuoto = tutti gli anni configurati;
# "latest" = ultimo anno configurato per ogni dataset (unico esempio valido
# per il batch completo); una lista esplicita vale per tutte le config del
# batch e ogni anno deve esistere in ciascuna (per anni diversi per dataset:
# `make run/<slug> YEARS=...`).
# In CI arriva dal reusable (input `years` -> DCL_PIPELINE_YEARS).
YEARS ?= $(DCL_PIPELINE_YEARS)
STEP ?= all

DATASETS := $(shell find datasets -name dataset.yml 2>/dev/null | sort)
SUPPORT  := $(shell find support -name dataset.yml 2>/dev/null | sort)

SUPPORT_BATCH := .tmp/support.txt
DATASET_BATCH := .tmp/datasets.txt
ALL_BATCH := .tmp/all.txt
CHECK_BATCH := .tmp/check.txt
YEAR_FLAG = $(if $(strip $(YEARS)),--years "$(strip $(YEARS))",)

config_for = $(firstword $(wildcard datasets/$(1)/dataset.yml support/$(1)/dataset.yml))

.PHONY: check run run-all run-batch run-raw run-clean run-mart batch-all \
        run/% status/% seeds test clean clean-runs help FORCE

$(SUPPORT_BATCH): FORCE
	@mkdir -p .tmp
	@printf '%s\n' $(SUPPORT) > $@

$(DATASET_BATCH): FORCE
	@mkdir -p .tmp
	@printf '%s\n' $(DATASETS) > $@

$(ALL_BATCH): FORCE
	@mkdir -p .tmp
	@printf '%s\n' $(SUPPORT) $(DATASETS) > $@

$(CHECK_BATCH): FORCE
	@mkdir -p .tmp
	@printf '%s\n' $(SUPPORT) $(DATASETS) > $@

check: $(CHECK_BATCH)
	@$(TOOLKIT) run preflight --batch $(CHECK_BATCH)

seeds: $(SUPPORT_BATCH)
	@if grep -q . $(SUPPORT_BATCH); then \
		$(TOOLKIT) run --batch $(SUPPORT_BATCH) --step all; \
	else \
		echo "Nessun support dataset"; \
	fi

run: $(DATASET_BATCH)
	@$(TOOLKIT) run --batch $(DATASET_BATCH) --step all $(YEAR_FLAG)

# Default (tutti gli anni): un solo processo per support + dataset (stesso
# comportamento/performance di prima). Con YEARS selezionato i support, che
# hanno un solo anno [2025], non vanno filtrati: seeds + run separati.
ifeq ($(strip $(YEARS)),)
run-all: $(ALL_BATCH)
	@$(TOOLKIT) run --batch $(ALL_BATCH) --step all
else
run-all: seeds run
endif

# Batch selettivo post-merge: esegue solo i dataset toccati (batch.txt dal workflow).
run-batch:
	@if [ -s batch.txt ]; then \
		$(TOOLKIT) run --batch batch.txt --step $(STEP) $(YEAR_FLAG); \
	else \
		echo "Nessun dataset da processare"; \
	fi

batch-all:
	@printf '%s\n' $(DATASETS) > batch.txt
	@echo "📦 $$(grep -c . batch.txt) dataset in batch.txt"

# Fasi del batch: richiedono gli input del layer in locale
# (raw per clean, clean per mart).
run-raw: $(DATASET_BATCH)
	@$(TOOLKIT) run --batch $(DATASET_BATCH) --step raw $(YEAR_FLAG)

run-clean: $(DATASET_BATCH)
	@$(TOOLKIT) run --batch $(DATASET_BATCH) --step clean $(YEAR_FLAG)

run-mart: $(DATASET_BATCH)
	@$(TOOLKIT) run --batch $(DATASET_BATCH) --step mart $(YEAR_FLAG)

run/% run-%:
	@cfg="$(call config_for,$*)"; \
	test -n "$$cfg" || { echo "❌ Dataset '$*' non trovato"; exit 1; }; \
	$(TOOLKIT) run --config "$$cfg" $(YEAR_FLAG)

status/% status-%:
	@cfg="$(call config_for,$*)"; \
	test -n "$$cfg" || { echo "❌ Dataset '$*' non trovato"; exit 1; }; \
	$(TOOLKIT) inspect runs --config "$$cfg"

test:
	$(PYTHON) -m pytest tests/ -q

clean:
	rm -rf out/data/_runs out/data/probe out/data/raw out/data/clean out/data/mart out/data/cross .tmp/ batch.txt

clean-runs:
	rm -rf out/data/_runs/

FORCE:

help:
	@echo "open-mur — Makefile (toolkit)"
	@echo ""
	@echo "  make check                       preflight aggregato (support + dataset)"
	@echo "  make run-all                     seeds + batch dataset"
	@echo "  make run                         batch dataset (senza seeds)"
	@echo "  make run-raw|run-clean|run-mart  batch dataset su un solo layer"
	@echo "  make run/<slug>                  pipeline di un dataset (es. run/interventi)"
	@echo "  make status/<slug>               ultimo run e stato di un dataset"
	@echo "  make batch-all + run-batch       esecuzione selettiva da batch.txt"
	@echo "  make test                        pytest su tests/"
	@echo "  make clean | clean-runs          pulizia output / run record"
	@echo ""
	@echo "Variabili: YEARS=latest (oppure lista valida per tutto il batch)  STEP=all|raw|clean|mart (run-batch)"
