PYTHON := .venv/bin/python

build:
	./script.sh 

describe:
	PYTHONPATH=. $(PYTHON) plotter/describe.py datasets/dataset_train.csv

plot:
	PYTHONPATH=. $(PYTHON) plotter/histogram.py datasets/dataset_train.csv
	PYTHONPATH=. $(PYTHON) plotter/scatter_plot.py datasets/dataset_train.csv
	PYTHONPATH=. $(PYTHON) plotter/pair_plot.py datasets/dataset_train.csv

train:
	PYTHONPATH=. $(PYTHON) model/logreg_train.py datasets/dataset_train.csv

trainsgd:
	PYTHONPATH=. $(PYTHON) model/logreg_train.py   datasets/dataset_train.csv --optimizer sgd

trainminibatch:
	PYTHONPATH=. $(PYTHON) model/logreg_train.py  datasets/dataset_train.csv --optimizer minibatch

predict:
	PYTHONPATH=. $(PYTHON) model/logreg_predict.py datasets/dataset_test.csv
	
# eval:
# 	PYTHONPATH=. $(PYTHON) evaluate.py  


clean:
	rm -rf *.npy
	rm -rf *.png
	rm -rf houses.csv
	rm -rf weights.json
	rm -rf */__pycache__
	rm -rf *.pyc