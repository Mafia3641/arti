.PHONY: install lint test run

install:
python -m pip install -U pip
python -m pip install -e .[dev]

lint:
ruff check .
black --check .
isort --check-only .

test:
pytest -q

run:
python -c "print('Run placeholder; implement app.main in P2')"
