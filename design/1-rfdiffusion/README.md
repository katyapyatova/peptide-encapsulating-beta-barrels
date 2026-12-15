# RFdiffusion backbone generation

This directory contains the RFdiffusion scripts and input structures used to generate initial backbone architectures for peptide-encapsulating β-barrels.

## Directory contents

| File | Description |
|---|---|
| `MOMP_G4S_diffusion.sh` | RFdiffusion backbone generation using the G4S scaffold. |
| `MOMP_SDG_SPD_diffusion.sh` | RFdiffusion backbone generation using the SDG/SPD scaffold. |
| `inputs/` | Input scaffold structures in PDB format. |

## Design protocol

RFdiffusion was used to generate N-terminal structural extensions while retaining the input β-barrel scaffold. The simulations employed a monomer radius-of-gyration guiding potential to promote compact architectures.

| Parameter | G4S scaffold | SDG/SPD scaffold |
|---|---|---|
| Contig | `17-50/A1-145` | `17-50/A1-140` |
| Number of designs | 10,000 | 1,000 |
| Guiding potential | `monomer_ROG` | `monomer_ROG` |
| Potential weight | 1 | 1 |
| Minimum distance | 5 | 5 |
| Guide scale | 2 | 2 |
| Guide decay | Quadratic | Quadratic |

## Requirements

- [RFdiffusion](https://github.com/RosettaCommons/RFdiffusion), including its dependencies and model weights.
- A CUDA-compatible GPU and an appropriately configured software environment.

## Execution

Activate the RFdiffusion environment and set the path to the RFdiffusion installation:

```bash
export RFDIFFUSION_DIR=/path/to/RFdiffusion
```

From this directory, execute the corresponding design scripts:

```bash
bash MOMP_G4S_diffusion.sh
bash MOMP_SDG_SPD_diffusion.sh
```

Generated structures are written to the corresponding subdirectories in `outputs/`.

## Subsequent design steps

Selected backbone architectures were used as starting points for further computational design. The selected backbone prototypes and subsequent design workflows are provided in [2-design-pipeline](../2-design-pipeline/).

The complete RFdiffusion-generated backbone ensembles are not included in this repository.