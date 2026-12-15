# Computational design pipeline

This directory contains the computational workflows used to design soluble β-barrels encapsulating three types of internal peptide elements:

- BBH: α-helix
- BBL: extended peptide
- BBHp: β-hairpin

## Directory contents

- `inputs/`: Backbone prototypes for the three design architectures.
- `soluble_tools.py`: Auxiliary functions used in the computational design workflows.

## 1. Backbone diversification

AlphaFold2-based sequence optimization (AF2seq) was used to generate structural ensembles starting from the backbone prototypes.

| Notebook | Architecture |
|---|---|
| `2-BBH_AF2seq_backbone_diversification.ipynb` | BBH |
| `2-BBL_AF2seq_backbone_diversification.ipynb` | BBL |
| `2-BBHp_AF2seq_backbone_diversification.ipynb` | BBHp |

Optimized sequences were structurally repredicted with and without backbone templates, followed by Amber relaxation.

## 2. Sequence design and structural reprediction

The diversified backbones were used as inputs for soluble ProteinMPNN sequence design. Designed sequences were subsequently evaluated by AlphaFold2 in single-sequence mode without structural templates.

| Notebook | Architecture |
|---|---|
| `3-BBH_ProteinMPNN_sequence_design.ipynb` | BBH |
| `3-BBL_ProteinMPNN_sequence_design.ipynb` | BBL |
| `3-BBHp_ProteinMPNN_sequence_design.ipynb` | BBHp |

Architecture-specific design parameters, backbone noise levels, model checkpoints and prediction settings are specified in the corresponding notebooks.

## Requirements

- ColabDesign
- AlphaFold2 and model weights
- Soluble ProteinMPNN and model weights
- CUDA-compatible GPU

The Conda environment specification is provided in [environments/ColabDesign.yml](../../environments/ColabDesign.yml).

## Execution

Launch Jupyter from this directory using the configured computational environment.

For each architecture:

1. Execute the corresponding AF2seq backbone diversification notebook.
2. Execute the corresponding ProteinMPNN sequence design notebook.
3. Proceed to computational filtering and design selection in [3-design_selection](../3-design_selection/).

Intermediate structures and prediction results are written to architecture-specific subdirectories within `results/`.

## Data availability

The three starting backbone prototypes are included in `inputs/`.

The complete intermediate backbone ensembles, designed sequence libraries and structural prediction outputs are not included in this repository due to their size. Computational screening results and selected designs are provided in the subsequent design selection directory.