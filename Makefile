describe:
	python plotter/describe.py datasets/dataset_train.csv

plot:
	python plotter/histogram.py datasets/dataset_train.csv
	python plotter/scatter_plot.py datasets/dataset_train.csv
	python plotter/pair_plot.py datasets/dataset_train.csv

train:
	python3 model/logreg_train.py datasets/dataset_train.csv 

predict:
	python3 model/logreg_predict.py datasets/dataset_test.csv > houses.csv

clean:
	rm -fR *.npy houses.csv