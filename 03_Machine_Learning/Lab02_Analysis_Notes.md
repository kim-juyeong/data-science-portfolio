# Lab 02. Ensemble Learning

## Objective
Compare the classification performance of Decision Tree and Random Forest using the Breast Cancer Wisconsin dataset.

## Dataset
- Breast Cancer Wisconsin dataset
- 569 samples
- 30 features
- Two classes: Malignant and Benign

## Methods
- Train/test split (80:20)
- Stratified sampling
- Decision Tree Classifier
- Random Forest Classifier (100 estimators)
- Accuracy, Precision, Recall, and F1-score
- Confusion Matrix

## Results

| Model | Accuracy | Precision | Recall | F1-score |
|---|---:|---:|---:|---:|
| Decision Tree | 0.9123 | 0.8478 | 0.9286 | 0.8864 |
| Random Forest | 0.9561 | 0.9512 | 0.9286 | 0.9398 |

## Interpretation

Random Forest achieved higher Accuracy, Precision, and F1-score than Decision Tree.

Both models showed the same Recall score of 0.9286.

The results suggest that Random Forest provided better overall classification performance in this experiment.

## Tools
Python, Pandas, Scikit-learn, Matplotlib
