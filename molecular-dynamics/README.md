# Molecular dynamics simulations and analysis

This directory contains the molecular dynamics (MD) simulation inputs and computational analysis used to compare the conformational ensembles of apo and holo β-barrels.

## Directory contents

- `systems/apo/`: Starting structure, topology, simulation parameters and execution script for the apo system.
- `systems/holo/`: Corresponding simulation files for the holo system.
- `MD_analysis.ipynb`: Comparative trajectory analysis and visualization.
- `results/`: Precomputed pairwise RMSD matrix, multidimensional scaling coordinates and figures.

## Molecular dynamics simulations

The systems were prepared using CHARMM-GUI and simulated using GROMACS 2024.3 with the CHARMM36m force field and TIP3P water model.

Production simulations were performed at 308.15 K and 1 bar, using a 2 fs integration time step. Coordinates were saved every 100 ps.

Each production simulation comprised ten consecutive 2 μs segments.

The simulation parameters, topology files and original execution scripts are provided in the corresponding system directories. The execution scripts may require adaptation to the local computing environment.

## Comparative conformational analysis

The analysis uses a 6 μs trajectory window corresponding to production segments 3–5 for each system.

The analysis workflow comprises:

1. Loading protein-only trajectories for the apo and holo systems.
2. Selecting the corresponding 145 barrel Cα atoms in each system.
3. Uniformly sampling 2,000 frames from each trajectory.
4. Calculating pairwise Cα RMSDs following optimal structural superposition.
5. Constructing a combined 4,000 × 4,000 RMSD distance matrix.
6. Performing two-dimensional multidimensional scaling (MDS).
7. Visualizing the conformational ensembles and selected illustrative structures.

## Requirements

- GROMACS 2024.3 for molecular dynamics simulations.
- MDAnalysis, NumPy, scikit-learn and Matplotlib for trajectory analysis and visualization.

The Conda environment specification for the analysis is provided in [environments/ColabDesign.yml](../environments/ColabDesign.yml).

## Trajectory data

The protein-only topology files are included in the corresponding system directories.

To repeat the trajectory-dependent calculations, place the corresponding processed trajectories in the following locations:

- `trajectories/apo.xtc`
- `trajectories/holo.xtc`

The trajectory files are not included in the Git repository due to their size.

## Precomputed results

| File | Description |
|---|---|
| `results/pairwise_RMSD_matrix.npy` | Combined pairwise RMSD distance matrix in nm. |
| `results/MDS_coordinates.npy` | Two-dimensional MDS coordinates. |
| `results/MDS_apo_holo_selected_frames.svg` | Conformational ensemble visualization with selected frames highlighted. |

The visualization is also provided in PDF and PNG formats.

## Execution and reproducibility

Launch Jupyter from this directory using the configured analysis environment and open `MD_analysis.ipynb`.

The supplied RMSD matrix and MDS coordinates allow downstream analysis and visualization without repeating trajectory-dependent RMSD calculations.