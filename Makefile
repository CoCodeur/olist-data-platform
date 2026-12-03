.PHONY: lint lint-fix

PY_SRC  = src/olist_data_platform/tests
SQL_SRC = src/olist_data_platform/sql

lint:
	uv run ruff check $(PY_SRC)
	uv run ruff format --check $(PY_SRC)
	uv run sqlfluff lint $(SQL_SRC)

lint-fix:
	uv run ruff check --fix $(PY_SRC)
	uv run ruff format $(PY_SRC)
	uv run sqlfluff fix $(SQL_SRC)