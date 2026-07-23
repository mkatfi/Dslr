describe:
	PYTHONPATH=. python plotter/describe.py datasets/dataset_train.csv

plot:
	PYTHONPATH=. python plotter/histogram.py datasets/dataset_train.csv
	PYTHONPATH=. python plotter/scatter_plot.py datasets/dataset_train.csv
	PYTHONPATH=. python plotter/pair_plot.py datasets/dataset_train.csv

train:
	PYTHONPATH=. python model/logreg_train.py datasets/dataset_train.csv

predict:
	PYTHONPATH=. python model/logreg_predict.py datasets/dataset_test.csv > houses.csv


clean:
	rm -rf *.npy
	rm -rf *.png
	rm -rf houses.csv
	rm -rf weights.json
	rm -rf */__pycache__
	rm -rf *.pyc