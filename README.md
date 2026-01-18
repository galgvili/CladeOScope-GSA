# CladeOScope - Interactive Shiny Application

[![DOI:10.1093/nargab/lqab024](https://img.shields.io/badge/DOI-10.1093%2Fnargab%2Flqab024-blue)](https://doi.org/10.1093/nargab/lqab024)

**Interactive web application for exploring functional gene interactions using phylogenetic profiling across evolutionary clades**

---

## Overview

This repository contains the **R Shiny web application** implementation of CladeOScope, a computational method for predicting functional interactions between human genes based on phylogenetic profiling across 1,905 species and 17 evolutionary clades.

### Publication

**CladeOScope: functional interactions through the prism of clade-wise co-evolution**  
Tomer Tsaban†, Doron Stupp†, Dana Sherill-Rofe, Idit Bloch, Elad Sharon, Ora Schueler-Furman, Reuven Wiener and Yuval Tabach*

†. These authors contributed equally  
\*. Correspondence: YuvalTab@ekmd.huji.ac.il

*NAR Genomics and Bioinformatics*, Volume 3, Issue 2, April 2021  
DOI: [10.1093/nargab/lqab024](https://doi.org/10.1093/nargab/lqab024)

---

## Method Summary

CladeOScope predicts functional gene interactions by:

1. **Multi-clade phylogenetic profiling**: Analyzing gene presence/absence patterns across 1,905 species organized into 17 evolutionary clades
2. **Correlation-based scoring**: Computing pairwise gene correlations within each clade
3. **Rank aggregation**: Combining clade-wise correlation ranks using minimum rank strategy
4. **Statistical significance**: Validating predictions against randomized gene sets

### Key Features

- **19,888 human genes** analyzed
- **Pre-computed gene scores** binned for efficient querying
- **Interactive heatmap visualizations** of phylogenetic profiles
- **Statistical significance testing** via randomization
- **Paralog-aware analysis** using Ensembl and HomoloGene data
- **Conservation analysis** across major evolutionary transitions

---

## Repository Structure

```
.
├── app.R                    # Main Shiny application with computational logic
├── data/                    # Configuration and metadata files
│   ├── gene_bin_details.csv                    # Gene score bin index
│   ├── clades_Unified_*.json                   # Clade taxonomy definitions
│   ├── genes_conservation_*.csv                # Gene conservation data
│   ├── species_*.csv                           # Species taxonomic mappings
│   ├── complete_rnd_sig_db_*.csv              # Statistical significance tables
│   └── ensembl_and_homologene_paralogs_*.csv  # Paralog data
├── www/                     # Web assets (legends, documentation)
├── docs/                    # Algorithm documentation
└── .gitignore
```

### Large Data Files (Not Included)

The following large data files must be downloaded separately:

- `data/gene_score_bins/` - Pre-computed gene pair scores (100+ CSV files, ~500MB total)
- `data/Homo_sapiens_NPP_*` - Normalized phylogenetic profiles
- `data/Homo_sapiens_LPP_*` - Log-transformed phylogenetic profiles
- `data/*.rds` - R binary data files

**Data availability**: See `docs/DATA_FORMAT.md` for download instructions and file specifications.

---

## Core Algorithm

### 1. Phylogenetic Profile Calculation

For each gene *g* across *n* species:
- **NPP (Normalized Phylogenetic Profile)**: Bit score normalized by query length
- **LPP (Log Phylogenetic Profile)**: Log-transformed scores

### 2. Clade-wise Correlation

For each clade *c*, compute Pearson correlation between gene pairs:

```
cor_c(g1, g2) = Pearson(NPP_c[g1], NPP_c[g2])
```

Quality filtering: Exclude low-confidence orthologs (bit score quantile threshold)

### 3. Rank Aggregation

Convert correlations to ranks within each clade, then aggregate using:

**Minimum Rank Strategy**:
```
score(g1, g2) = min{rank_c(g1, g2) for all clades c}
```

**Geometric Mean Rank**:
```
rank_c(g1, g2) = sqrt(rank_forward * rank_reverse)
```

### 4. Statistical Significance

- Compare against randomized gene sets matched by conservation level
- Binned significance tables for efficient lookup
- FDR-corrected p-values

---

## Installation

### Prerequisites

- R ≥ 4.0.0
- RStudio (recommended)

### Required R Packages

```r
install.packages(c(
  "shiny",
  "shinyjs",
  "shinycssloaders",
  "DT",
  "plotly",
  "heatmaply",
  "jsonlite",
  "data.table",
  "dplyr",
  "tidyr"
))
```

### Setup

1. Clone this repository:
```bash
git clone <repository-url>
cd CladeOScope-Shiny
```

2. Download large data files (see `docs/DATA_FORMAT.md`)

3. Run the application:
```r
shiny::runApp("app.R")
```

---

## Usage

### Basic Query

1. Enter gene symbol(s) in the search interface
2. View correlation heatmap and phylogenetic profiles
3. Examine statistical significance against random background
4. Download results as CSV

### Advanced Features

- **Multi-gene queries**: Analyze functional modules
- **Custom clade selection**: Focus on specific evolutionary lineages
- **Paralog filtering**: Option to exclude/highlight paralogs
- **Conservation binning**: Group genes by conservation level

---

## Implementation Details

### Performance Optimizations

- **Pre-computed scores**: All pairwise correlations pre-calculated and binned
- **Lazy loading**: Data loaded on-demand to minimize memory footprint
- **Efficient indexing**: Binary search for score lookup in sorted bins
- **Reactive caching**: Shiny reactive values cache computed results

### Data Processing Pipeline

The application implements the following computational workflow:

1. **Gene ID mapping**: Symbol → Entrez ID → matrix index
2. **Score retrieval**: Binary search in pre-computed score bins
3. **Significance lookup**: Match to randomization database by conservation bin
4. **Profile extraction**: Subset NPP/LPP matrices for selected genes
5. **Visualization**: Generate interactive heatmaps with plotly/heatmaply

See `docs/CALCULATIONS.md` for detailed formulas and pseudocode.

---

## Documentation

- **[METHODOLOGY.md](docs/METHODOLOGY.md)**: Detailed algorithm description
- **[DATA_FORMAT.md](docs/DATA_FORMAT.md)**: Data file specifications and schemas
- **[CALCULATIONS.md](docs/CALCULATIONS.md)**: Mathematical formulas and computational details

---

## Citation

When using this software, please cite:

```bibtex
@article{Tsaban_2021,
    doi = {10.1093/nargab/lqab024},
    url = {https://doi.org/10.1093/nargab/lqab024},
    year = 2021,
    month = {apr},
    publisher = {Oxford University Press ({OUP})},
    volume = {3},
    number = {2},
    author = {Tomer Tsaban and Doron Stupp and Dana Sherill-Rofe and Idit Bloch and Elad Sharon and Ora Schueler-Furman and Reuven Wiener and Yuval Tabach},
    title = {{CladeOScope}: functional interactions through the prism of clade-wise co-evolution},
    journal = {{NAR} Genomics and Bioinformatics}
}
```

When using the NPP phylogenetic profiles, also cite:

```bibtex
@article{Tabach2012,
    doi = {10.1038/nature11779},
    url = {https://doi.org/10.1038/nature11779},
    year = {2012},
    month = dec,
    publisher = {Springer Science and Business Media {LLC}},
    volume = {493},
    number = {7434},
    pages = {694--698},
    author = {Yuval Tabach and Allison C. Billi and Gabriel D. Hayes and Martin A. Newman and Or Zuk and Harrison Gabel and Ravi Kamath and Keren Yacoby and Brad Chapman and Susana M. Garcia and Mark Borowsky and John K. Kim and Gary Ruvkun},
    title = {Identification of small {RNA} pathway genes using patterns of phylogenetic conservation and divergence},
    journal = {Nature}
}
```

---

## Related Resources

- **Python implementation**: [github.com/dst1/CladeOScope](https://github.com/dst1/CladeOScope) - Original method implementation with benchmarking code
- **Web server**: [Coming soon] - Public deployment of this Shiny application
- **Data repository**: See publication for Zenodo links to phylogenetic profiles

---

## License

[Specify license - e.g., MIT, GPL-3, etc.]

---

## Contact

For questions and support:
- **Email**: YuvalTab@ekmd.huji.ac.il
- **Issues**: Use GitHub issue tracker
