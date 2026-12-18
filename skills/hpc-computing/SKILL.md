---
name: hpc-computing
description: Prepare, submit, monitor, or troubleshoot scientific workloads on HPC clusters using Slurm, including job arrays, resource estimates, checkpointing, and recovery of failed runs.
---

# HPC computing with Slurm

## 1. Inspect the workload

- Check existing batch scripts, cluster documentation, modules, environments, filesystem conventions, and allocation limits. Use site-specific launch commands.
- Identify independent tasks, threads per process, MPI ranks, GPU requirements, peak memory, and I/O patterns.
- Estimate resources from a representative pilot or completed jobs. Distinguish elapsed time from CPU time and per-task memory from total node memory.

## 2. Prepare the job

- Match nodes, tasks, CPUs per task, and GPUs to the actual parallelism. Check thread pools in NumPy, BLAS, and OpenMP to avoid oversubscription.
- Keep shell variables out of literal `#SBATCH` directives. Supply dynamic settings through submission arguments.
- For arrays, map each index to a stable parameter set, seed, and unique output path. Test the first and last indices and limit concurrency to available resources.
- Create log directories before submission. Include job and array task identifiers in logs. Record the code revision, environment, command, and input selection.
- Keep checkpoints separate from final outputs. Write to a temporary file on the same filesystem, then rename after a successful write. Verify restart compatibility.

## 3. Validate and run

- Check shell syntax and paths. Use `sbatch --test-only` where supported to check scheduler options. This does not execute the workload.
- Keep heavy computation off login nodes. Test a representative task on allocated resources before a large campaign when feasible.
- Submit only within the requested scope and budget. A request to write or inspect a script alone does not authorize submission.
- Capture job IDs. If submission status is unclear, check the queue and accounting before retrying to prevent duplicate workloads.

## 4. Diagnose and recover

- Use `squeue` for active jobs and pending reasons. Inspect `sacct` job and step records for state, exit code, elapsed time, and peak memory where available.
- Compare scheduler records with logs and expected outputs. Distinguish application errors, timeouts, memory limits, preemption, and node failures.
- Verify completeness and scientific validity before marking a run successful. Check for partial files even after a zero exit code.
- Preserve completed tasks. Retry only affected indices within the authorized scope after diagnosing the failure. Stop repeated failures and report the unresolved cause.
- Report job IDs, current state, output locations, and any remaining work. Distinguish submission from completion.
