# Data Files

This directory contains **small configuration and metadata files** required for the CladeOScope Shiny application.

## Files Included in Repository

✅ **Configuration Files** (Total: ~4 MB)
- `clades_Unified_*.json` - Clade taxonomy definitions (253 KB)
- `gene_bin_details.csv` - Gene-to-bin mapping index (1.3 MB)
- `genes_conservation_*.csv` - Gene conservation scores (865 KB)
- `species_*.csv` - Species taxonomic information (278 KB total)
- `ensembl_and_homologene_paralogs_*.csv` - Paralog annotations (1.6 MB)

## Large Files NOT Included (Must Download Separately)

❌ **Statistical Significance Tables** (~310 MB)
- `complete_rnd_sig_db_3_to_50_17_clades.csv` (131 MB)
- `complete_rnd_sig_db_51_to_100_17_clades.csv` (179 MB)

❌ **Gene Score Bins** (~500 MB)
- `gene_score_bins/gene_scores_bin_*.csv` (130+ files)

❌ **Phylogenetic Profile Matrices** (~3 GB)
- `Homo_sapiens_NPP_Unified_072020_classic_*`
- `Homo_sapiens_NPP_Unified_072020_LPP_*`
- `all_clades_for_random_*.rds`

---

## Download Instructions

### Option 1: Full Data Package (Recommended)

Download the complete data archive from:
- **Zenodo**: [DOI to be added]
- **Size**: ~4.5 GB compressed

```bash
# Download and extract
wget https://zenodo.org/record/XXXXXX/files/CladeOScope_data.tar.gz
tar -xzf CladeOScope_data.tar.gz -C data/
```

### Option 2: Individual Files

If you only need specific files:

1. **Statistical significance tables** - Required for p-value calculations
2. **Gene score bins** - Required for gene pair score lookups  
3. **NPP matrices** - Required for phylogenetic profile visualization

Contact: YuvalTab@ekmd.huji.ac.il for data access

---

## File Descriptions

See `docs/DATA_FORMAT.md` for detailed specifications of all data files, including:
- File formats and schemas
- Data provenance
- Column descriptions
- File size information

---

## Why Are Large Files Not in Git?

GitHub has a 100 MB file size limit. The statistical significance tables (131 MB and 179 MB) exceed this limit and are excluded per `.gitignore`.

Additionally, the full dataset (~4.5 GB) is too large for efficient Git versioning. These files are:
- **Binary/numerical data** - not source code
- **Pre-computed results** - can be regenerated using the Python scripts in the original [CladeOScope repository](https://github.com/dst1/CladeOScope)
- **Static data** - doesn't change with code updates

For scientific reproducibility, these files are archived on Zenodo with permanent DOIs.
