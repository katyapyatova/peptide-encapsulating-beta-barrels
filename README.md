# De novo designed peptide-encapsulating β-barrels

This repository contains the computational design workflows, structural models and analysis code associated with the manuscript **"Unveiling molecular recognition mechanisms in de novo designed beta-barrels."**

The study explores the designability and molecular recognition properties of soluble β-barrels that encapsulate structurally diverse peptide elements within their cores, including α-helices (BBH), extended peptides (BBL) and β-hairpins (BBHp).

## Design architectures

<p align="center">
  <img src="assets/git-target-structures.png" width="65%" alt="Peptide-encapsulating β-barrel architectures">
</p>

## Computational design workflow

<p align="center">
  <img src="assets/git-pipeline.png" width="100%" alt="Computational design pipeline">
</p>

## Repository organization

| Directory | Description |
|---|---|
| [design/1-rfdiffusion](design/1-rfdiffusion/) | Generation of initial β-barrel backbone architectures using RFdiffusion. |
| [design/2-design-pipeline](design/2-design-pipeline/) | Backbone diversification through AlphaFold2-based sequence optimization, soluble ProteinMPNN sequence design and structural reprediction. |
| [design/3-design_selection](design/3-design_selection/) | Computational filtering, structural screening and selection of designs for experimental characterization. |
| [structural-diversity](structural-diversity/) | Structural comparison of designed β-barrels with natural β-barrel domains from the CATH database using Foldseek and UMAP. |
| [molecular-dynamics](molecular-dynamics/) | Molecular dynamics simulation inputs and comparative analysis of apo and holo conformational ensembles. |
| [environments](environments/) | Conda environment specifications for the computational workflows. |

## Software and dependencies

The computational workflows use RFdiffusion, ColabDesign, AlphaFold2, soluble ProteinMPNN, Foldseek, GROMACS and MDAnalysis.

Conda environment specifications are provided in the `environments/` directory. Additional software requirements and execution instructions are described in the README files accompanying each workflow.

## Reproducibility and data availability

The repository includes computational notebooks, simulation parameters, selected structural models, processed analysis tables and figure-generation code.

Precomputed results are provided for selected computational analyses to facilitate inspection and visualization without repeating computationally intensive calculations.

Large intermediate design ensembles, external structural databases, model weights and molecular dynamics trajectories are not included in the Git repository. Additional input requirements are described in the corresponding workflow documentation.