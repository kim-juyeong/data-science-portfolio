# HW02. ANOVA and Clustering

## 1. One-Way ANOVA

**Dataset:** Iris

### Objective
Examine whether the average petal length differs among the three Iris species.

### Methods
- Grouping data by species
- One-way ANOVA using `scipy.stats`
- Boxplot visualization

### Results
- F-statistic: 1180.1612
- p-value: 2.856777e-91
- Rejected the null hypothesis at the 0.05 significance level.

The results indicate statistically significant differences in average petal length among the three species.

## 2. Clustering Analysis

**Dataset:** Titanic

### Objective
Compare DBSCAN and Agglomerative Clustering using different distance metrics.

### Methods
- Data preprocessing and missing-value removal
- Feature selection and standardization
- DBSCAN and Agglomerative Clustering
- Comparison using silhouette scores

### Results

| Algorithm | Distance Metric | Silhouette Score |
|---|---|---:|
| DBSCAN | Euclidean | 0.3638 |
| DBSCAN | Manhattan | 0.4800 |
| DBSCAN | Cosine | -0.0709 |
| Agglomerative | Euclidean | 0.5510 |
| Agglomerative | Manhattan | 0.5847 |
| Agglomerative | Cosine | 0.5088 |

Agglomerative Clustering with the Manhattan distance metric achieved the highest silhouette score among the tested settings.

## Tools
Python, Pandas, NumPy, SciPy, Scikit-learn, Matplotlib, Seaborn
