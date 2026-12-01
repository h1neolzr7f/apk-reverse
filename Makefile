.PHONY: check test test-contract gates clean

check: gates test

gates:
	python3 check_repo.py
	python3 check_refs.py
	python3 check_budget.py
	python3 check_routing.py

test:
	pytest -q

test-contract:
	pytest -q -rx tests/cli/test_cli_contract.py

clean:
	rm -rf .pytest_cache __pycache__
