# CladeOScope Methodology

Detailed computational methodology and algorithm description for the CladeOScope Shiny application.

---

## Table of Contents

1. [Overview](#overview)
2. [Phylogenetic Profiling](#phylogenetic-profiling)
3. [Clade-wise Analysis](#clade-wise-analysis)
4. [Score Calculation](#score-calculation)
5. [Statistical Significance](#statistical-significance)
6. [Implementation Details](#implementation-details)

---

## Overview

CladeOScope predicts functional gene interactions by analyzing co-evolution patterns across multiple evolutionary clades. The method is based on the principle that functionally related genes tend to be gained or lost together during evolution.

### Key Innovation

Unlike traditional phylogenetic profiling methods that analyze all species together, CladeOScope:

1. **Partitions species into evolutionary clades** (e.g., Vertebrata, Insecta, Fungi)
2. **Computes correlations within each clade independently**
3. **Aggregates signals across clades** using rank-based methods
4. **Reduces noise** from phylogenetic biases and uneven species sampling

This multi-clade approach improves prediction accuracy, especially for genes with clade-specific evolutionary patterns.

---

## Phylogenetic Profiling

### Input Data

**Species Set**: 1,905 species across the tree of life
- Coverage: Eukaryotes, Bacteria, Archaea
- Taxonomic distribution: Balanced across major clades
- Source: NCBI taxonomy database

**Gene Set**: 19,888 human protein-coding genes
- Gene IDs: NCBI Entrez Gene IDs
- Ortholog detection: Reciprocal best BLAST hits
- Quality filtering: E-value and bit score thresholds

### Profile Types

#### 1. Normalized Phylogenetic Profile (NPP)

For gene *g* in species *s*:

```
NPP[g, s] = BitScore[g, s] / QueryLength[g]
```

**Properties**:
- Range: [0, ∞), typically [0, 5]
- Interpretation: Sequence similarity strength normalized by gene length
- Handling missing orthologs: NPP = 0

#### 2. Log Phylogenetic Profile (LPP)

```
LPP[g, s] = log₁₀(BitScore[g, s] + 1)
```

**Properties**:
- Reduces impact of outlier bit scores
- Stabilizes variance across genes
- Used for visualization

### Quality Filtering

**Low-confidence orthologs** are filtered based on:

1. **Bit score quantile threshold**:
   ```
   For each gene g:
     q₉₀[g] = 90th percentile of BitScore[g, :]
     If BitScore[g, s] < 40 AND BitScore[g, s] < q₉₀[g]:
       NPP[g, s] = NA  (excluded from correlation)
   ```

2. **E-value threshold**: E-value ≤ 1e-3 for inclusion

---

## Clade-wise Analysis

### Clade Definition

**17 evolutionary clades** spanning major taxonomic groups:

| Clade | Example Taxa | # Species |
|-------|-------------|-----------|
| Vertebrata | Human, mouse, zebrafish | ~150 |
| Insecta | Drosophila, mosquito, bee | ~100 |
| Nematoda | C. elegans, parasitic worms | ~50 |
| Fungi | Yeast, filamentous fungi | ~200 |
| Viridiplantae | Arabidopsis, rice, algae | ~80 |
| ... | ... | ... |

**Minimum clade size**: 20 species (clades with fewer species excluded)

**Clade hierarchy**: Stored in JSON format with taxonomic IDs

### Correlation Calculation

For each clade *c*, compute pairwise Pearson correlation:

```
cor_c(g₁, g₂) = Pearson(NPP_c[g₁, :], NPP_c[g₂, :])
```

Where `NPP_c[g, :]` is the phylogenetic profile of gene *g* across species in clade *c*.

**Pearson correlation formula**:

```
r = Σᵢ[(xᵢ - x̄)(yᵢ - ȳ)] / √[Σᵢ(xᵢ - x̄)² · Σᵢ(yᵢ - ȳ)²]
```

**Handling missing values**:
- Pairwise complete observations (exclude NA positions)
- Minimum overlap: Require ≥10 species with valid scores for both genes

---

## Score Calculation

### Rank Transformation

Within each clade *c*, convert correlations to ranks:

```
For each gene g:
  Sort all correlations cor_c(g, g') in descending order
  Assign ranks: rank_c(g, g') = position in sorted list
```

**Rank range**: [1, N-1] where N = 19,888 genes

### Symmetric Rank

To account for directional asymmetry:

```
rank_sym(g₁, g₂) = √[rank(g₁→g₂) · rank(g₂→g₁)]
```

**Geometric mean** ensures both directions contribute equally.

### Multi-clade Aggregation

**Method 1: Minimum Rank** (Default)

```
score(g₁, g₂) = min{rank_c(g₁, g₂) : c ∈ Clades}
```

**Interpretation**: Best rank across all clades
- Robust to clade-specific noise
- Captures signals that may be weak globally but strong in specific lineages

**Method 2: Cumulative Log Rank**

```
score(g₁, g₂) = Σ_c [log₂(rank_c(g₁, g₂))] / |Clades|
```

**Interpretation**: Average log-rank across clades
- Aggregates weak signals from multiple clades
- More sensitive but less robust

**Method 3: Maximum Correlation**

```
score(g₁, g₂) = max{cor_c(g₁, g₂) : c ∈ Clades}
```

**Interpretation**: Best correlation across clades
- Direct correlation measure (not rank-based)
- Can be dominated by phylogenetically biased clades

### Final Score Transformation

For consistency with "higher = better" convention:

```
final_score = -score  (for rank-based methods)
```

This allows AUC/ROC analysis where higher scores indicate stronger predicted interactions.

---

## Statistical Significance

### Randomization Strategy

**Problem**: Not all gene pairs are equally likely to co-evolve by chance
- Highly conserved genes correlate more strongly by chance
- Conservation level affects baseline correlation

**Solution**: Conservation-matched random controls

### Conservation Binning

1. **Calculate conservation score** for each gene:
   ```
   conservation(g) = # clades where gene is present
   ```

2. **Bin genes** by conservation level:
   - Bin 1: Present in 1-3 clades (poorly conserved)
   - Bin 2: Present in 4-6 clades
   - Bin 3: Present in 7-9 clades
   - Bin 4: Present in 10-12 clades
   - Bin 5: Present in 13+ clades (highly conserved)

3. **Generate random pairs** within and across bins:
   - Same-bin pairs: Both genes from bin *i*
   - Cross-bin pairs: One gene from bin *i*, one from bin *j*

### Significance Calculation

For a gene pair (g₁, g₂) with score S:

1. **Determine conservation bins**: bin(g₁), bin(g₂)

2. **Retrieve random distribution**:
   ```
   random_scores = scores from random pairs with same bin combination
   ```

3. **Calculate empirical p-value**:
   ```
   p = (# random scores ≥ S) / (# random pairs)
   ```

4. **FDR correction**: Benjamini-Hochberg procedure across all tested pairs

### Pre-computed Significance Tables

**Storage**: `data/complete_rnd_sig_db_*.csv`

**Structure**:
- Rows: Bins from score ranges [3-50] and [51-100]
- Columns: Percentile thresholds (90%, 95%, 99%, etc.)
- Values: Score thresholds at each percentile

**Lookup algorithm**:
```
1. Find conservation bins for gene pair
2. Load appropriate significance table
3. Binary search for score in table
4. Interpolate to get exact percentile/p-value
```

---

## Implementation Details

### Pre-computation Strategy

**Challenge**: Computing all N×N pairwise scores on-the-fly is infeasible (N=19,888)

**Solution**: Pre-compute and bin all scores

#### Score Binning

1. **Calculate all pairwise scores** offline using Python/R
2. **Sort genes** by a consistent ordering (e.g., Entrez ID)
3. **Store upper triangle** of score matrix (N×(N-1)/2 values)
4. **Bin into manageable files** (~10,000 scores per file)

**File structure**: `data/gene_score_bins/gene_scores_bin_X.csv`

```csv
gene1_index,gene2_index,score
0,1,-1234.5
0,2,-2345.6
...
```

#### Efficient Lookup

**Index file**: `data/gene_bin_details.csv`

```csv
gene_entrez_id,gene_symbol,bin_start,bin_end
1,A1BG,1,10000
2,A2M,10001,20000
...
```

**Lookup algorithm**:
```
1. Map gene symbol → Entrez ID → gene index
2. Calculate pair index: pair_idx = gene1 < gene2 ? (gene1, gene2) : (gene2, gene1)
3. Lookup bin containing pair_idx using index
4. Load bin file and binary search for exact pair
5. Return score
```

**Complexity**: O(log B) where B ≈ 10,000 (bin size)

### Memory Management

**Lazy loading**:
- Load bin files only when requested
- Cache recently used bins in memory
- Unload old bins when memory limit reached

**Matrix subsetting**:
- NPP/LPP matrices stored in compressed format
- Extract only requested genes/clades for visualization
- Use sparse matrix representations where appropriate

### Visualization

**Heatmap generation**:
1. Extract NPP sub-matrix for selected genes
2. Hierarchical clustering (optional): Ward's method on correlation distance
3. Render with plotly/heatmaply for interactivity
4. Add annotations: species names, clade boundaries

**Performance**:
- Limit to ≤100 genes for interactive heatmaps
- Pre-calculate dendrograms for common gene sets
- Use WebGL rendering for large matrices

---

## Parameter Choices

### Key Parameters and Justification

| Parameter | Value | Rationale |
|-----------|-------|-----------|
| Min clade size | 20 species | Balance between clade-specificity and statistical power |
| Bit score quantile | 90th percentile | Filters lowest 10% of hits per gene (likely false positives) |
| Bit score threshold | 40 | BLAST convention for marginal homology |
| E-value threshold | 1e-3 | Standard cutoff for significant homology |
| Conservation bins | 5 levels | Balances granularity with sample size for randomization |
| Random pairs per bin | 10,000+ | Ensures stable p-value estimates |

### Sensitivity Analysis

See original publication (Tsaban et al., 2021) for:
- Performance comparison across parameter settings
- Robustness to clade selection
- Impact of minimum clade size
- Correlation vs rank-based aggregation

---

## Computational Complexity

**Pre-computation** (one-time):
- Correlation matrices: O(C · N² · S) where C=clades, N=genes, S=species
- Rank transformation: O(C · N² log N)
- Total time: ~10 hours on 16-core server

**Query time** (per gene pair):
- Score lookup: O(log B) ≈ 13 comparisons
- Significance lookup: O(log T) ≈ 10 comparisons (T=table size)
- Total: <1 millisecond per pair

**Scalability**:
- Linear in number of query genes
- Independent parallelization for multiple queries
- RAM usage: ~2GB for full application

---

## References

1. **Tsaban et al. (2021)** - NAR Genomics and Bioinformatics
   - Original CladeOScope publication
   - Benchmarking and validation

2. **Tabach et al. (2012)** - Nature
   - Normalized phylogenetic profiling method
   - NPP table construction

3. **Pellegrini et al. (1999)** - PNAS
   - Original phylogenetic profiling concept

4. **Barker & Pagel (2005)** - Nature
   - Theory of correlated evolution
