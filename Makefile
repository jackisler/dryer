# One place for every check. CI runs `make check`, so local and CI match.

TOOLS := .tools
CRAPPER_REPO ?= https://github.com/unclebob/crapper.git
DRYER_REPO ?= https://github.com/unclebob/dryer.git
# Prefer local copies in ~/Source; otherwise clone into .tools/.
CRAPPER_DIR ?= $(firstword $(wildcard $(HOME)/Source/crapper) $(TOOLS)/crapper)
DRYER_DIR ?= $(firstword $(wildcard $(HOME)/Source/dryer) $(TOOLS)/dryer)
LCOV := target/coverage/python/lcov.info

.PHONY: setup hooks lint format types test crap dry build check clean

setup:
	uv sync

hooks:
	uvx pre-commit install --hook-type pre-commit --hook-type pre-push

lint:
	uv run ruff check .
	uv run ruff format --check .

format:
	uv run ruff check --fix .
	uv run ruff format .

types:
	uv run ty check

test:
	uv run pytest --cov --cov-report=term-missing --cov-report=lcov:$(LCOV)

# Complexity x coverage: fail if any function scores above 10.
crap: test $(CRAPPER_DIR)/crapper
	$(CRAPPER_DIR)/crapper --use-existing-coverage --threshold 10 src

# Structural duplication: fail on any pair scoring 0.8 or above.
dry: $(DRYER_DIR)/dryer
	@out="$$($(DRYER_DIR)/dryer --threshold 0.8 src)"; echo "$$out"; \
	  ! echo "$$out" | grep -q DUPLICATE

build:
	uv build

check: lint types test crap dry build

clean:
	rm -rf .tools target dist .metrics .coverage .pytest_cache .ruff_cache

$(TOOLS)/crapper/crapper:
	git clone -q --depth 1 $(CRAPPER_REPO) $(TOOLS)/crapper

$(TOOLS)/dryer/dryer:
	git clone -q --depth 1 $(DRYER_REPO) $(TOOLS)/dryer
