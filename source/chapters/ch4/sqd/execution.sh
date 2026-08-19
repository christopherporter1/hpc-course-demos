#!/bin/bash
#
#SBATCH --job-name=sqd-execution
#SBATCH --output=/shared/chapters/ch4/sqd/sqd-execution.out
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --partition=quantum
#SBATCH --gres=qpu:1
#SBATCH --qpu=ibm_fez

source /shared/pyenv/bin/activate
srun python /shared/chapters/ch4/sqd/execution.py
