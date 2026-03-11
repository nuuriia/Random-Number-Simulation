# Random-Number-Simulation
Implementation and statistical validation of a Pseudo-Random Number Generator (PRNG) using the Blum Blum Shub (BBS) algorithm. Project developed for "Modelització i Simulació de Sistemes" (Bachelor's in AI, UPC - FIB).

This project was developed for the course Modelització i Simulació de Sistemes in the Bachelor’s Degree in Artificial Intelligence at FIB (UPC). It focuses on the implementation of a custom Pseudo-Random Number Generator (PRNG) and the subsequent statistical analysis to verify its uniformity and randomness.Project DescriptionThe project is divided into two main phases: Generation and Validation. The goal is to ensure that the numbers produced by the mathematical algorithm follow a Continuous Uniform Distribution $U(0, 1)$ and are suitable for simulation purposes.

The repository is organized as follows:
- codi_cplus.cpp / codi_java.java: The generators. They use large prime numbers (p, q) to ensure a long period and high-quality randomness.
- random_numbers.txt: The resulting dataset containing 1000 generated pseudo-random samples.
- codiR.R: The analysis script that performs:
    Descriptive Statistics: Summary, histograms, and boxplots.
    Chi-Square Goodness-of-Fit Test: Comparing the observed frequencies against a theoretical uniform distribution.
    Distribution Fitting: Using the fitdistrplus library to compare the sample against Uniform and Normal distributions.
