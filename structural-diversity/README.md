# Structural diversity of β-barrels

This directory contains the computational workflow used to compare de novo designed β-barrels with naturally occurring β-barrel architectures from the CATH structural classification database.

## Directory contents

- `CATH_structural_diversity.ipynb`: Dataset preparation, structural comparisons, dimensionality reduction and visualization.
- `inputs/my-designs/`: Structural models of the 25 experimentally selected designs and three backbone prototypes.
- `results/`: Precomputed structural comparison results, similarity and distance matrices, UMAP coordinates and figures.

## Analysis workflow

1. Filter CATH v4.4 S40 domains belonging to the mainly β class, retaining structures with domain lengths of 50–600 residues and resolution of 3 Å or better.
2. Select one representative per homology superfamily, yielding 1,072 domains.
3. Perform all-versus-all structural comparisons using Foldseek with TM-align alignment.
4. Construct symmetric TM-score similarity matrices and corresponding distance matrices.
5. Extract the β-barrel architecture (CATH 2.40), comprising 244 representative domains across 46 topologies.
6. Perform bidirectional structural comparisons between the designed structures and CATH representatives.
7. Generate a two-dimensional UMAP embedding of natural β-barrels and project the designed structures into the same embedding.
8. Identify the three highest-scoring natural structural matches from distinct PDB entries for each designed structure.

## Requirements

The Conda environment specification is provided in [environments/CATH.yml](../environments/CATH.yml).

The analysis uses Foldseek, NumPy, pandas, SciPy, scikit-learn, UMAP and Matplotlib.

## External input data

To reproduce the complete analysis, obtain the following CATH v4.4 files from the [CATH database](https://www.cathdb.info/) and place them in `inputs/`:

- `cath-domain-list.txt`
- `cath-names.txt`
- `cath-dataset-nonredundant-S40.list`
- `cath-dataset-nonredundant-S40.pdb.tgz`

These external database files are not included in the repository.

## Provided results

| Directory | Contents |
|---|---|
| `results/foldseek_all_vs_all/` | All-versus-all structural comparisons and TM-score matrices. |
| `results/design_projection/` | Bidirectional design-to-CATH comparisons and symmetric TM scores. |
| `results/beta_barrels_only/` | β-barrel distance matrices, UMAP coordinates, structural matches and figures. |

The filtered CATH domain lists and selected homology superfamily representatives are also provided in `results/`.

## Design identifiers

Some precomputed structural comparison tables retain historical design identifiers used during the original analysis. The notebook includes a mapping to the final BBH, BBL and BBHp nomenclature used in the manuscript.

The original comparison tables are retained without modification.

## Execution and reproducibility

Launch Jupyter from this directory using the configured CATH environment and open `CATH_structural_diversity.ipynb`.

The complete workflow can be executed after obtaining the required CATH database files.

Precomputed comparison tables and distance matrices are provided to enable downstream analysis without repeating the computationally intensive Foldseek searches.

UMAP is performed using precomputed structural distances, with 15 neighbors, a minimum distance of 0.10 and a random seed of 42.