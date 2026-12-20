.PHONY: figures test bom
figures:
	cd code/figures && python make_all.py
test:
	python -m unittest discover -s code/tests -v
bom:
	python code/analysis/bom_usd.py
