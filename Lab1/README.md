# Project 1: Dimensionality Reduction & Data Compression

This section explores advanced matrix factorization techniques to achieve low-rank approximations of large datasets. By applying these algorithms to visual data, we analyze the trade-offs between computational efficiency, reconstruction error, and rank constraints.

### Contents
* **`HW1_SF2526.pdf`**: Detailed analytical report. Includes error convergence plots for greedy algorithms and Randomized Singular Value Decomposition (SVD). Mathematically validates the Eckart-Young theorem and highlights how SVD provides optimal low-rank approximations, whereas Interpolative Decomposition (ID) offers superior interpretability for visual datasets.

### Implementations
All executable scripts and helper functions are located in the `src/` directory, featuring implementations for computing approximate orthonormal bases, truncated SVDs, and CPQR-factorization for ID.