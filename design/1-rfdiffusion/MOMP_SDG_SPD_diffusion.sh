#!/bin/bash

python "$RFDIFFUSION_DIR/scripts/run_inference.py" \
    inference.output_prefix=outputs/MOMP_SDG_SPD/design \
    inference.input_pdb=inputs/MOMP_SDG_SPD_scaffold.pdb \
    'contigmap.contigs=[17-50/A1-140]' \
    inference.num_designs=1000 \
    'potentials.guiding_potentials=["type:monomer_ROG,weight:1,min_dist:5"]' \
    potentials.guide_scale=2 \
    potentials.guide_decay="quadratic"
