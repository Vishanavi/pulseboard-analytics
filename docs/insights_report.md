# Week 3 – Life Expectancy Data Analysis: Key Insights Report

## 1. Introduction

This report presents the statistical and exploratory analysis of the Life Expectancy dataset. The objective was to identify relationships between health, education and economic indicators, analyze global life expectancy trends, compare developed and developing countries, and identify countries showing significant improvements or declines.

The analysis was performed using Python, Pandas, NumPy, SciPy, Matplotlib and Seaborn.

## 2. Correlation and Relationship Analysis

Pearson correlation coefficients were calculated to measure the relationships between selected variables and life expectancy.

| Variables | Pearson Correlation |
|---|---:|
| Schooling vs Life Expectancy | +0.713054 |
| Adult Mortality vs Life Expectancy | -0.696390 |

Both calculations used 2,938 observations and produced p-values below 0.001.

**Key Insight 1:** Schooling has a strong positive association with life expectancy. Countries with higher schooling values generally tend to have higher life expectancy.

**Key Insight 2:** Adult Mortality has a strong negative association with life expectancy. Higher adult mortality is associated with lower life expectancy.

These findings indicate that education and mortality are important factors associated with population health.

## 3. Global Life Expectancy Trends

The analysis examined changes in life expectancy across countries and over time.

The comparison between developed and developing countries showed:

- Initial life expectancy gap: 12.18 years.
- Final life expectancy gap: 11.02 years.
- Reduction in the gap: 1.16 years.

**Key Insight 3:** The life expectancy gap between developed and developing countries narrowed by approximately 1.16 years over the comparison period. However, a considerable difference remained.

## 4. Country Improvement Analysis

Countries were compared using their first and last available life expectancy observations.

The three countries with the largest improvements were:

| Country | Starting Year | Ending Year | Starting Life Expectancy | Ending Life Expectancy | Improvement |
|---|---:|---:|---:|---:|---:|
| Zimbabwe | 2000 | 2015 | 46.0 | 67.0 | +21.0 |
| Eritrea | 2000 | 2015 | 45.3 | 64.7 | +19.4 |
| Zambia | 2000 | 2015 | 43.8 | 61.8 | +18.0 |

**Key Insight 4:** Zimbabwe recorded the largest improvement, with life expectancy increasing by 21 years between 2000 and 2015. Eritrea and Zambia also demonstrated substantial improvements.

## 5. Countries with Declining Life Expectancy

The analysis identified nine countries with negative changes in life expectancy between their first and last available observations.

Some notable examples include:

| Country | Starting Life Expectancy | Ending Life Expectancy | Change |
|---|---:|---:|---:|
| Saint Vincent and the Grenadines | 79.0 | 73.2 | -5.8 |
| Libya | 78.0 | 72.7 | -5.3 |
| Paraguay | 79.0 | 74.0 | -5.0 |
| Yemen | 68.0 | 65.7 | -2.3 |
| Romania | 77.0 | 75.0 | -2.0 |
| Iraq | 70.0 | 68.9 | -1.1 |

The analysis also identified four countries with little or no change between 2000 and 2015:

- Brazil: 0.0 years
- Estonia: -0.4 years
- Grenada: -0.4 years
- Somalia: 0.0 years

Stagnation was defined as a change between -0.5 and +0.5 years.

**Key Insight 5:** Improvements in life expectancy were not uniform. While several countries experienced substantial progress, nine countries experienced declines and four showed relatively little change.

## 6. Outlier Analysis

A linear regression relationship between schooling and life expectancy was used to identify observations that differed substantially from the predicted values.

Examples of observations with lower life expectancy than predicted included:

| Country | Year | Actual Life Expectancy | Residual |
|---|---:|---:|---:|
| Haiti | 2010 | 36.3 | -25.85 |
| Malawi | 2000 | 43.1 | -23.41 |
| Botswana | 2002 | 46.0 | -23.01 |
| Botswana | 2003 | 46.4 | -22.40 |
| Côte d'Ivoire | 2002 | 47.7 | -22.14 |

Some observations with higher life expectancy than predicted included Antigua and Barbuda and Bosnia and Herzegovina. These observations had schooling recorded as zero, which should be checked for possible missing or unrecorded values.

Outliers represent unusual observations relative to the fitted linear relationship and should not automatically be treated as incorrect data.

## 7. Conclusion

The Week 3 analysis identified several important relationships and patterns in the Life Expectancy dataset.

The findings demonstrate a strong positive association between schooling and life expectancy and a strong negative association between adult mortality and life expectancy. The developed and developing country comparison showed a narrowing gap, while the country-level analysis revealed both substantial improvements and declines.

The analysis also highlighted unusual observations that may require further investigation.

Overall, this analysis demonstrates how statistical methods and data visualization can be used to identify patterns, compare populations and communicate meaningful insights from real-world datasets.

## 8. Tools and Technologies Used

- Python
- Pandas
- NumPy
- SciPy
- Matplotlib
- Seaborn
- Jupyter Notebook
- Visual Studio Code
- Git and GitHub

## 9. Data Visualizations

### 1. Correlation Heatmap
![Correlation Heatmap](correlation_heatmap.png)

### 2. Global Life Expectancy Trend
![Global Life Expectancy Trend](global_life_expectancy_trend.png)

### 3. Developed vs Developing Countries
![Developed vs Developing](developed_vs_developing.png)

### 4. Top 3 Country Improvements
![Top 3 Country Improvements](top_3_country_improvements.png)

### 5. Schooling vs Life Expectancy Outliers
![Outlier Analysis](schooling_life_expectancy_outliers.png)
