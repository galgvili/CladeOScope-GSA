# Data Format Specifications

Complete description of data files, formats, and schemas used in the CladeOScope Shiny application.

---

## Table of Contents

1. [Overview](#overview)
2. [Gene Score Data](#gene-score-data)
3. [Phylogenetic Profiles](#phylogenetic-profiles)
4. [Taxonomy and Clade Data](#taxonomy-and-clade-data)
5. [Statistical Significance Data](#statistical-significance-data)
6. [Paralog Data](#paralog-data)
7. [Download Instructions](#download-instructions)

---

## Overview

The CladeOScope application requires several types of data files:

**Included in repository** (small configuration files):
- Gene metadata and bin indices
- Clade definitions and species mappings
- Statistical significance tables
- Paralog annotations

**Not included** (large binary/matrix files):
- Pre-computed gene pair scores (~500MB)
- Phylogenetic profile matrices (~2GB)
- Species profile data (RDS files)

---

## Gene Score Data

### Gene Bin Details

**File**: `data/gene_bin_details.csv`

**Description**: Index mapping genes to their score bin files

**Format**: CSV with header

**Columns**:
```csv
gene_id,gene_symbol,bin_file,row_start,row_end
```

| Column | Type | Description |
|--------|------|-------------|
| `gene_id` | Integer | NCBI Entrez Gene ID |
| `gene_symbol` | String | HGNC gene symbol |
| `bin_file` | Integer | Bin file number (e.g., 1, 11, 101) |
| `row_start` | Integer | First row index in bin file for this gene |
| `row_end` | Integer | Last row index in bin file for this gene |

**Example**:
```csv
gene_id,gene_symbol,bin_file,row_start,row_end
1,A1BG,1,1,19887
2,A2M,1,19888,39774
9,NAT1,11,1,19886
```

**Usage**: Fast lookup of which bin file contains scores for a given gene

**Size**: ~20,000 rows (one per gene)

---

### Gene Score Bins

**Files**: `data/gene_score_bins/gene_scores_bin_*.csv` (NOT INCLUDED)

**Description**: Pre-computed pairwise gene scores, partitioned into bins

**Format**: CSV with header

**Columns**:
```csv
gene1_id,gene2_id,score
```

| Column | Type | Description |
|--------|------|-------------|
| `gene1_id` | Integer | First gene's Entrez ID (gene1 < gene2) |
| `gene2_id` | Integer | Second gene's Entrez ID |
| `score` | Float | CladeOScope score (negative rank) |

**Example**:
```csv
gene1_id,gene2_id,score
1,2,-15234.5
1,3,-8765.3
1,4,-12456.8
```

**Bin Naming Convention**:
- `gene_scores_bin_1.csv`: Scores for gene pairs starting with gene ID 1
- `gene_scores_bin_11.csv`: Scores for gene pairs starting with gene ID 11
- Pattern: Bins at positions 1, 11, 101, 111, 1001, 1011, etc.

**Properties**:
- Scores are **symmetric**: score(A,B) = score(B,A)
- Only upper triangle stored: gene1_id < gene2_id
- Scores are **negative ranks** (more negative = better prediction)
- Typical range: [-1, -198,870,000]

**Size per bin**: ~10MB (10,000-20,000 rows per bin)

**Total bins**: ~130 files

**Total size**: ~500MB uncompressed

---

## Phylogenetic Profiles

### Normalized Phylogenetic Profiles (NPP)

**Files**: 
- `data/Homo_sapiens_NPP_Unified_072020_classic_1905_species_FIXED_ORDER_fixed_ids_052023` (NOT INCLUDED)
- `data/Homo_sapiens_NPP_Unified_072020_LPP_1905_species_FIXED_ORDER_fixed_ids_052023` (NOT INCLUDED)

**Description**: Gene-by-species matrices of ortholog bit scores

**Format**: Tab-delimited text (no header)

**Structure**:
```
Rows: 19,888 genes (ordered by Entrez ID)
Columns: 1,905 species (ordered by taxonomy)
Values: Bit scores normalized by query length
```

**NPP (Classic)**:
```
NPP[gene, species] = BitScore / QueryLength
```

**LPP (Log-transformed)**:
```
LPP[gene, species] = log₁₀(BitScore + 1)
```

**Properties**:
- Missing orthologs: 0 (or very small values)
- Typical range: [0, 5] for NPP, [0, 0.7] for LPP
- Matrix is dense but many values near zero

**Size**: ~1.5GB per matrix (uncompressed)

**Alternative storage**: Binary RDS format for faster loading

---

### Species Metadata

**File**: `data/species_dict_for_9606_072020_1905_species_with_NCBI_FIXED_ORDER_082022.csv`

**Description**: Species information and ordering

**Format**: CSV with header

**Columns**:
```csv
species_index,taxid,species_name,common_name,clade_main
```

| Column | Type | Description |
|--------|------|-------------|
| `species_index` | Integer | Column index in NPP matrix (1-1905) |
| `taxid` | Integer | NCBI Taxonomy ID |
| `species_name` | String | Scientific name |
| `common_name` | String | Common name (if available) |
| `clade_main` | String | Primary clade assignment |

**Example**:
```csv
species_index,taxid,species_name,common_name,clade_main
1,9606,Homo sapiens,Human,Vertebrata
2,9598,Pan troglodytes,Chimpanzee,Vertebrata
150,7227,Drosophila melanogaster,Fruit fly,Insecta
```

**Size**: 1,905 rows

---

## Taxonomy and Clade Data

### Clade Definitions

**File**: `data/clades_Unified_072020_unfilt_1905_species_FIXED_ORDER_18082022_fixed_111886.json`

**Description**: Hierarchical clade structure with species assignments

**Format**: JSON

**Structure**:
```json
{
  "Eukaryota": {
    "taxid": [9606, 9598, ...],
    "species_count": 1500,
    "children": {
      "Vertebrata": {
        "taxid": [9606, 9598, ...],
        "species_count": 150
      },
      "Insecta": {
        "taxid": [7227, ...],
        "species_count": 100
      }
    }
  }
}
```

**Key Fields**:
- `taxid`: Array of NCBI taxonomy IDs for species in this clade
- `species_count`: Number of species in clade
- `children`: Nested sub-clades (hierarchical)

**Clades Available** (17 total):
1. Eukaryota (all eukaryotes)
2. Vertebrata
3. Insecta
4. Nematoda
5. Fungi
6. Viridiplantae
7. Protostomia
8. Arthropoda
9. Deuterostomia
10. Metazoa
11. Opisthokonta
12. Archaeplastida
13. Stramenopiles
14. Alveolata
15. Excavata
16. Bacteria
17. Archaea

**Size**: ~500KB

---

### Species Clade Annotations

**Files**:
- `data/species_main_clades_FIXED_ORDER_082022.csv`
- `data/species_13_annotation_clades_FIXED_ORDER_082022.csv`
- `data/species_upper_4_annotation_clades_FIXED_ORDER_082022.csv`

**Description**: Species-to-clade membership at different taxonomic levels

**Format**: CSV with header

**Main Clades File**:
```csv
species_index,taxid,clade_name
1,9606,Vertebrata
2,9598,Vertebrata
```

**13 Annotation Clades**: Finer-grained clade assignments

**Upper 4 Clades**: Highest-level groupings (Eukaryota, Bacteria, Archaea, Viruses)

**Size**: 1,905 rows each

---

## Statistical Significance Data

### Random Significance Database

**Files**:
- `data/complete_rnd_sig_db_3_to_50_17_clades.csv`
- `data/complete_rnd_sig_db_51_to_100_17_clades.csv`

**Description**: Pre-computed percentile thresholds for random gene pairs, stratified by conservation bin

**Format**: CSV with header

**Columns**:
```csv
bin1,bin2,percentile_90,percentile_95,percentile_99,...
```

| Column | Type | Description |
|--------|------|-------------|
| `bin1` | Integer | Conservation bin of first gene (3-17) |
| `bin2` | Integer | Conservation bin of second gene (3-17) |
| `percentile_X` | Float | Score threshold at Xth percentile |

**Example**:
```csv
bin1,bin2,percentile_90,percentile_95,percentile_99
3,3,-5000.2,-8000.5,-15000.8
3,4,-4500.3,-7500.6,-14000.9
```

**Conservation Bins**:
- Bin 3: Genes present in 3 clades
- Bin 4: Genes present in 4 clades
- ...
- Bin 17: Genes present in all 17 clades

**Usage**:
1. Determine conservation bins for gene pair
2. Lookup (bin1, bin2) row in table
3. Compare score to percentile thresholds
4. Determine significance level

**Size**: ~10,000 rows per file

---

### Gene Conservation Data

**File**: `data/genes_conservation_in_all_clades_052023_19888_genes.csv`

**Description**: Per-gene conservation scores across clades

**Format**: CSV with header

**Columns**:
```csv
gene_id,gene_symbol,n_clades_present,conservation_score,clade_1,clade_2,...
```

| Column | Type | Description |
|--------|------|-------------|
| `gene_id` | Integer | Entrez Gene ID |
| `gene_symbol` | String | Gene symbol |
| `n_clades_present` | Integer | Number of clades with ortholog (3-17) |
| `conservation_score` | Float | Weighted conservation metric |
| `clade_X` | Binary | 1 if present in clade X, 0 otherwise |

**Example**:
```csv
gene_id,gene_symbol,n_clades_present,conservation_score,Vertebrata,Insecta,Fungi
1,A1BG,5,0.35,1,0,0
2,A2M,12,0.85,1,1,1
```

**Usage**: Stratify genes by conservation level for significance testing

**Size**: 19,888 rows

---

## Paralog Data

### Paralog Annotations

**File**: `data/ensembl_and_homologene_paralogs_07062022_NPP_genes_fixed_052023.csv`

**Description**: Paralog relationships for human genes

**Format**: CSV with header

**Columns**:
```csv
gene_id,gene_symbol,paralog_id,paralog_symbol,source,paralog_type
```

| Column | Type | Description |
|--------|------|-------------|
| `gene_id` | Integer | Query gene Entrez ID |
| `gene_symbol` | String | Query gene symbol |
| `paralog_id` | Integer | Paralog gene Entrez ID |
| `paralog_symbol` | String | Paralog gene symbol |
| `source` | String | Database source (Ensembl/HomoloGene) |
| `paralog_type` | String | Relationship type (within-species duplication) |

**Example**:
```csv
gene_id,gene_symbol,paralog_id,paralog_symbol,source,paralog_type
1,A1BG,2,A2M,Ensembl,within_species_paralog
```

**Usage**: 
- Flag paralog pairs in correlation analysis
- Option to exclude/highlight paralogs
- Understand duplication-driven co-evolution

**Sources**:
- **Ensembl Compara**: Phylogeny-based paralog detection
- **HomoloGene**: Sequence-similarity based grouping

**Size**: ~50,000 paralog pairs

---

## Download Instructions

### Large Data Files

The following files are **not included in this repository** due to size constraints:

1. **Gene score bins** (~500MB)
   - Location: [Provide Zenodo/Figshare link]
   - Files: `gene_score_bins/*.csv`
   - Required: Yes

2. **Phylogenetic profiles** (~3GB)
   - Location: [Provide Zenodo link]
   - Files: `Homo_sapiens_NPP_*` and `*.rds`
   - Required: Yes

3. **Binary data caches** (~1GB)
   - Location: [Provide link]
   - Files: `*.rds`
   - Required: No (will be regenerated)

### Download Script

**Option 1: Manual Download**

1. Visit data repository: [INSERT ZENODO DOI]
2. Download `CladeOScope_data.tar.gz`
3. Extract to `data/` directory:
```bash
tar -xzf CladeOScope_data.tar.gz -C data/
```

**Option 2: Automated Script** (Coming soon)

```r
# Run from R console in project directory
source("scripts/download_data.R")
download_cladeo scope_data()
```

### Data Integrity

**Checksums** (MD5):
```
gene_score_bins.tar.gz: [INSERT MD5]
NPP_matrices.tar.gz: [INSERT MD5]
```

**Verification**:
```bash
md5sum -c checksums.txt
```

---

## File Size Summary

| Category | Files | Total Size | Included |
|----------|-------|------------|----------|
| Gene metadata | 1 | 1 MB | ✓ |
| Taxonomy/clades | 4 | 2 MB | ✓ |
| Significance tables | 2 | 5 MB | ✓ |
| Paralog data | 1 | 2 MB | ✓ |
| **Score bins** | 130 | 500 MB | ✗ |
| **NPP matrices** | 2 | 3 GB | ✗ |
| **RDS caches** | 3 | 1 GB | ✗ |
| **TOTAL** | 143 | **~4.5 GB** | 10 MB in repo |

---

## Data Provenance

### Original Data Sources

1. **NCBI Taxonomy**: Species tree and taxonomic IDs
   - URL: https://www.ncbi.nlm.nih.gov/taxonomy
   - Version: 2020-07

2. **BLAST Searches**: Ortholog detection
   - Database: NCBI nr (non-redundant protein)
   - Version: 2020-07
   - Parameters: E-value ≤ 1e-3, reciprocal best hits

3. **Ensembl Compara**: Paralog annotations
   - URL: https://www.ensembl.org/info/genome/compara/
   - Version: Release 104 (2021)

4. **HomoloGene**: Paralog groups
   - URL: https://www.ncbi.nlm.nih.gov/homologene
   - Build: 68

### Data Processing Pipeline

See Python implementation: [github.com/dst1/CladeOScope](https://github.com/dst1/CladeOScope)

**Key steps**:
1. BLAST search: Human proteins vs 1,905 genomes
2. Bit score normalization (NPP calculation)
3. Clade-wise correlation computation
4. Rank transformation and aggregation
5. Statistical significance via randomization
6. Binning and indexing for efficient lookup

---

## Data Updates

**Current version**: May 2023

**Update frequency**: Annual (or as needed for major releases)

**Versioning**: Date-stamped filenames (e.g., `052023` = May 2023)

**Backward compatibility**: Older data files may work but are not guaranteed

---

## Questions?

For data-related questions:
- **Email**: YuvalTab@ekmd.huji.ac.il
- **Issues**: GitHub issue tracker
- **Data requests**: See publication for Zenodo links
