<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./style/logos/nwu-logo-white.png" />
    <source media="(prefers-color-scheme: light)" srcset="./style/logos/nwu-logo-purple.png" />
    <img alt="North-West University (NWU) Logo" src="./style/logos/nwu-logo-purple.png" width="300" />
  </picture>
</p>

<h1 align="center">Statistical Learning with Applications in Python — NWU CBMI (Honours)</h1>

<p align="center">
  <strong>Centre for Business Mathematics and Informatics (CBMI)</strong> · Faculty of Natural and Agricultural Sciences · <strong>North-West University (NWU)</strong>
</p>

<p align="center">
  <a href="https://thabangtheactuarycoder.github.io/NWU-CBMI-Statistical-Learning/"><img src="https://img.shields.io/badge/Course%20Notes%20%26%20Slides-Read%20Online-722A82?style=flat-square" alt="Read Online" /></a>
  <img src="https://img.shields.io/badge/Centre-CBMI%20(NWU)-4A1B55?style=flat-square" alt="CBMI NWU" />
  <img src="https://img.shields.io/badge/Stack-Python%20%7C%20Quarto%20%7C%20LaTeX-1B7A78?style=flat-square" alt="Python Quarto LaTeX" />
</p>

---

Postgraduate Honours lecture slide suite and interactive online course notes for the **Centre for Business Mathematics and Informatics (CBMI)**, Faculty of Natural and Agricultural Sciences, **North-West University (NWU)**.

Designed by aligning the core Honours Analytics syllabus (Supervised Learning, Neural Networks, and Unsupervised Learning) with ***An Introduction to Statistical Learning: with Applications in Python*** (James, Witten, Hastie, Tibshirani & Taylor, 2023 — **ISLP**) and modern Python tooling (`ISLP`, `statsmodels`, `scikit-learn`, `xgboost`, `torch`, `mlxtend`).

- **Interactive Course Notes (GitHub Pages):** https://thabangtheactuarycoder.github.io/NWU-CBMI-Statistical-Learning/
- **Compiled Lecture Slides (PDF):** [`pdf/`](./pdf/)
- **LaTeX Slide Sources:** [`slides/`](./slides/)
- **Quarto Book Sources:** [`notes/`](./notes/)

## Lecture Suite & Notes Overview

| Deck | Section | Topics Covered | ISLP Alignment | Slides PDF |
| :--- | :--- | :--- | :--- | :---: |
| `L01_Supervised_Learning_Validation` | Section A: Supervised Learning | Statistical learning framework, reducible vs. irreducible error, Bias–Variance trade-off, Validation Set, LOOCV, $k$-Fold CV, Bootstrap | Ch. 2 & Ch. 5 | [PDF](./pdf/L01_Supervised_Learning_Validation.pdf) |
| `L02_Linear_Selection_Regularisation` | Section A: Supervised Learning | Multiple linear regression, subset selection ($C_p$/AIC/BIC/Adj-$R^2$), Ridge ($L_2$), Lasso ($L_1$), Elastic-Net, high-dimensional considerations | Ch. 3 & Ch. 6 | [PDF](./pdf/L02_Linear_Selection_Regularisation.pdf) |
| `L03_Classification_Models_Evaluation` | Section A: Supervised Learning | Logistic regression (MLE, log-odds, inference), LDA/QDA & Bayes classifier, confusion matrices, ROC/AUC, PR curves, regularised logistic regression | Ch. 4 | [PDF](./pdf/L03_Classification_Models_Evaluation.pdf) |
| `L04_NonLinear_Models_KNN` | Section A: Supervised Learning | Polynomial regression, step functions, regression & natural cubic splines, smoothing splines, GAMs, $K$-Nearest Neighbours (regression & classification), curse of dimensionality | Ch. 7 & §3.5 | [PDF](./pdf/L04_NonLinear_Models_KNN.pdf) |
| `L05_Trees_Ensembles_Boosting` | Section A: Supervised Learning | Regression & classification trees (RSS, Gini, cross-entropy), cost-complexity pruning, Bagging & OOB error, Random Forests, variable importance, Gradient Boosting, XGBoost, PDPs | Ch. 8 | [PDF](./pdf/L05_Trees_Ensembles_Boosting.pdf) |
| `L06_Neural_Networks_Deep_Learning` | Section B: Neural Networks | Perceptrons & update rule, feedforward MLPs, universal approximation, activations & losses, gradient descent & backpropagation derivations, validation analysis, weight decay, dropout, CNNs/RNNs, double descent | Ch. 10 | [PDF](./pdf/L06_Neural_Networks_Deep_Learning.pdf) |
| `L07_Unsupervised_Learning` | Section C: Unsupervised Learning | Principal Components Analysis (PCA/SVD), matrix completion, Association Rule Mining (support, confidence, lift, Apriori), dissimilarity metrics (Euclidean, Gower), $K$-Means, Agglomerative Hierarchical Clustering & linkages, validation workflow | Ch. 12 + ARM | [PDF](./pdf/L07_Unsupervised_Learning.pdf) |

## Building the Slides & Notes

### Lecture Slides (LaTeX Beamer)

```bash
make all
```

Compiled PDFs are written to `pdf/`. To rebuild a single deck:

```bash
make pdf/L01_Supervised_Learning_Validation.pdf
```

### Online Course Notes (Quarto Book)

```bash
cd notes
quarto render
```

Pushing to `main` automatically deploys the updated Quarto Book and slide PDFs via GitHub Actions (`.github/workflows/publish-book.yml`).

## Branding & Styling

Shared NWU CBMI theme lives in [`style/nwu-cbmi-beamer.sty`](./style/nwu-cbmi-beamer.sty) (NWU Purple `#722A82`, Dark Purple `#4A1B55`, Slate Grey `#5F6B73`, Teal `#1B7A78`, Amber Accent `#D9822B`, and official NWU logos in [`style/logos/`](./style/logos/)).
