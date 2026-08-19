#!/bin/bash
#
#SBATCH --job-name=execution
#SBATCH --output=/shared/chapters/ch3/workflows/execution.out
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --partition=quantum
#SBATCH --gres=qpu:1
#SBATCH --qpu=ibm_fez

# Your script goes here
source /shared/pyenv/bin/activate
srun python /shared/chapters/ch3/workflows/execution.py
