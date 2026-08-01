# 🧙 Hogwarts Features Explorer (DSLR)

## 📖 About The Project

**Hogwarts Features Explorer** is a Data Science project inspired by the 42 School **DSLR (Data Science x Logistic Regression)** project.

The goal of this project is to analyze Hogwarts student data, discover patterns between features and Hogwarts Houses, visualize relationships between courses, and build a **multiclass Logistic Regression classifier** from scratch to predict students' Houses.

The project contains two main parts:

1. **Exploration & Visualization**
   - Analyze dataset statistics
   - Study feature distributions
   - Find correlations between features
   - Discover which features best separate Houses

2. **Machine Learning Model**
   - Implement Logistic Regression from scratch
   - Train a classifier for each Hogwarts House
   - Predict Houses for unknown students

---

# 📂 Project Structure

```

Dslr/
│
├── datasets/
│   ├── dataset_train.csv
│   └── dataset_test.csv
│
├── model/
│   ├── **init**.py
│   ├── constants.py
│   ├── logreg_train.py
│   └── logreg_predict.py
│
├── plotter/
│   ├── **init**.py
│   ├── describe.py
│   ├── histogram.py
│   ├── scatter_plot.py
│   └── pair_plot.py
│
├── Makefile
├── requirements.txt
└── README.md

```

---

# 📊 Dataset

The dataset contains Hogwarts students with numerical features representing their grades in different courses.

Features:

- Arithmancy
- Astronomy
- Herbology
- Defense Against the Dark Arts
- Divination
- Muggle Studies
- Ancient Runes
- History of Magic
- Transfiguration
- Potions
- Care of Magical Creatures
- Charms
- Flying

The target variable is:

```

Hogwarts House

```

Possible values:

```

Gryffindor
Hufflepuff
Ravenclaw
Slytherin

````

---

# ⚙️ Installation

## Requirements

- Python >= 3.11
- pip
- make

---

## 1. Clone the repository

```bash
git clone git@github.com:mkatfi/Dslr.git

cd Dslr
````

---

## 2. Create virtual environment

```bash
python3 -m venv .venv
```

Activate it:

### Linux / macOS

```bash
source .venv/bin/activate
```

### Windows

```bash
.venv\Scripts\activate
```

---

## 3. Install dependencies

```bash
pip install -r requirements.txt
```

## |2 & 3| (¬_¬) just make this for Create virtual environment && Install dependencies 
```
make build
``` 
----
# (×_×)  (0_0)  (x_x)


# 🚀 Usage (¬_¬)

The project is controlled using `Makefile`.

---

# 1. Dataset Description

Generate custom descriptive statistics:

```bash
make describe
```

This displays:

* Count
* Mean
* Standard deviation
* Minimum
* Maximum
* Percentiles
* IQR
* Range
* Coefficient of variation
* MAD

This is a custom implementation similar to:

```python
pandas.describe()
```

without using `describe()`.

---

# 2. Data Visualization

Generate all visual analysis:

```bash
make plot
```

The project generates:

## Histogram Analysis

Finds the most homogeneous feature between Houses.

Method:

* Creates density histograms
* Compares House distributions
* Selects the feature with the lowest difference score

---

## Scatter Plot Analysis

Finds the strongest correlated feature pair using:

* Pearson correlation coefficient

Example:

```
Astronomy ↔ Defense Against the Dark Arts
Correlation: 0.85
```

---

## Pair Plot Analysis

Creates a feature relationship matrix and calculates:

* Feature separability
* ANOVA F-score ranking

This helps identify the best features for classification.

---

# 3. Train Logistic Regression Model

Train the classifier:

```bash
make train
```

The model:

* Uses Logistic Regression implemented from scratch
* Does not use sklearn LogisticRegression
* Uses gradient descent optimization

The training process:

1. Initialize weights
2. Calculate predictions
3. Compute loss
4. Calculate gradients
5. Update weights
6. Repeat until convergence

Output:

```
weights.json
loss_curves.png
```

---

# 4. Predict Houses

Run prediction on the test dataset:

```bash
make predict
```

Output:

```
houses.csv
```

Example:

```csv
Index,Hogwarts House
0,Gryffindor
1,Slytherin
2,Ravenclaw
```

---

# 5. Clean Generated Files

Remove generated files:

```bash
make clean
```

Removes:

* Model weights
* Predictions
* Generated plots
* Python cache files

---

# 🧠 Algorithms Used

## Descriptive Statistics

Implemented manually:

* Mean
* Median
* Variance
* Standard deviation
* Percentiles
* IQR
* MAD

---

## Histogram Homogeneity Score

For each feature:

1. Split values by House
2. Build histograms
3. Compare distributions
4. Select the most homogeneous feature

---

## Pearson Correlation

Measures relationship between two numerical features:

* Close to `1` → strong positive correlation
* Close to `-1` → strong negative correlation
* Close to `0` → weak correlation

---

## ANOVA F-score

Ranks features by how well they separate Hogwarts Houses.

Higher score:

```
Feature has stronger classification power
```

---

## Logistic Regression

The classifier uses:

```
prediction = sigmoid(WX + B)
```

Training uses:

* Binary classifiers
* Gradient descent
* Cross entropy loss

One classifier is trained for each House:

```
Gryffindor
Hufflepuff
Ravenclaw
Slytherin
```

Final prediction:

```
House = classifier with highest probability
```

---

# 🛠 Technologies

* Python 3
* NumPy
* Pandas
* Matplotlib
* Scikit-learn (ANOVA only)
* Makefile

---

# 👨‍💻 Author

Ismail Elhassouni

42 Network / 1337 Coding School

Project: DSLR - Data Science x Logistic Regression

* (×_×)  = not seeing / eyes closed
* (._.)  = quiet / no expression
* (-_-)  = not talking
* (0_0)  = surprised / looking
* (=_=)  = tired / ignoring
* (¬_¬)  = not interested
* (•_•)  = neutral face
* (0-0)  = not listening
* (0&0)  = not talking
* (0.0)  = not seeing
