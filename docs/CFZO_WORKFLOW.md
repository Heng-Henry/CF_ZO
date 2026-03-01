# CF-ZO Workflow

This file documents the minimal end-to-end CF-ZO workflow.

## 1) Install overlay into Cobra
```bash
bash install_into_cobra1115.sh /abs/path/to/cobra_1115
```

## 2) Enable CF-ZO runtime path
```bash
export COBRA_USE_CFZO_MAMBA=1
```

## 3) Run offline calibration
Example entrypoint:
```bash
python scripts/offline_calibration.py \
  --config <your-config> \
  --output-path <output_dir>/mamba_scale.pt
```

The calibration output is a state dict for CF-ZO scales (typically `mamba_scale` tensors).

## 4) Optional grid search on Slurm
```bash
sbatch scripts/slurm_cfzo_grid.sh
```

Expected outputs:
- per-run calibration checkpoints
- summary CSV/TSV in the run output directory configured by script env vars

## 5) Runtime loading behavior
- Legacy checkpoints that do not include CF-ZO keys can still load.
- Allowed missing keys: suffix `*.mixer.mamba_scale`.
- Any other missing/unexpected keys raise an error.

## 6) Common checks
- Ensure `COBRA_USE_CFZO_MAMBA=1` is visible in logs.
- Ensure calibration output file exists and is non-empty.
- Ensure downstream evaluation reads the intended checkpoint and scale state dict.
