#!/bin/bash
#
#SBATCH --job-name=optimization
#SBATCH --output=/shared/chapters/ch3/workflows/optimization.out
#SBATCH --ntasks=2
#SBATCH --partition=normal
#SBATCH --qpu=ibm_fez

# Your script goes here
source /shared/pyenv/bin/activate
srun python /shared/chapters/ch3/workflows/optimization.py
