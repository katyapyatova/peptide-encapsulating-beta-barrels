#!/bin/bash

python "$RFDIFFUSION_DIR/scripts/run_inference.py" \
    inference.output_prefix=outputs/MOMP_G4S/design \
    inference.input_pdb=inputs/MOMP_G4S_scaffold.pdb \
    'contigmap.contigs=[17-50/A1-145]' \
    inference.num_designs=10000 \
    'potentials.guiding_potentials=["type:monomer_ROG,weight:1,min_dist:5"]' \
    potentials.guide_scale=2 \
    potentials.guide_decay="quadratic"
