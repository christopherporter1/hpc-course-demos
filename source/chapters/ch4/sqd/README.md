Run these commands to start your job and watch the Slurm queue.
```shell
MAPPING_JOB=$(sbatch --parsable mapping.sh)
OPTIMIZE_JOB=$(sbatch --parsable --dependency=afterok:$MAPPING_JOB optimization.sh)
EXECUTE_JOB=$(sbatch --parsable --dependency=afterok:$OPTIMIZE_JOB execution.sh)
POSTPROCESSING_JOB=$(sbatch --parsable --dependency=afterok:$EXECUTE_JOB postprocessing.sh)
watch squeue
```
When all jobs have completed press ctrl+c to return to the command line.

> **Backend name:** `optimization.sh` and `execution.sh` request `--qpu=ibm_fez`,
> which every IBM Quantum Open Plan account can access. If you want a different
> backend, change it to one listed in your `qrmi_config.json`. Requesting a backend
> your instance can't access will cause the job to fail to acquire the QPU resource.