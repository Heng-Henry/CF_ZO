# AI Code Map (CF-ZO Overlay)

This document maps CF-ZO files to pipeline stages so an AI/code reviewer can navigate quickly.

## 1) Core model path
- `cobra/models/mamba/mamba_cfzo.py`
  - CF-ZO Mamba implementation.
  - Defines `mamba_scale` and CF-ZO related runtime behavior.
  - Includes activation capture helpers used by calibration.

- `cobra/models/mamba/modeling_mamba.py`
  - Integrates CF-ZO Mamba class into HF-style model wrapper.
  - Switch control:
    - `COBRA_USE_CFZO_MAMBA=1` -> use CF-ZO Mamba implementation.
  - Contains Mamba block creation and generation/decode path glue code.

- `cobra/models/backbones/llm/mamba.py`
  - Cobra LLM backbone wrapper.
  - Uses `d_model` as canonical embed dimension (important for Mamba variants).

## 2) Checkpoint loading compatibility
- `cobra/models/vlms/cobra.py`
  - Handles state_dict loading for Cobra VLM.
  - Allows legacy checkpoints missing CF-ZO-only keys (`*.mixer.mamba_scale`).
  - Fails fast for other missing/unexpected key mismatches.

## 3) Calibration/optimization logic
- `cobra/training/optimizer/cf_zo.py`
  - CF-ZO parameter container and optimization loop.
  - Main API:
    - `CFZOParams`
    - `calibrate_mamba_scales(...)`

- `cobra/training/optimizer/__init__.py`
  - Public export surface for CF-ZO optimizer module.

## 4) Entry scripts
- `scripts/offline_calibration.py`
  - CLI entrypoint for offline CF-ZO calibration.
  - Loads data, runs calibration, writes `mamba_scale` state dict output.

- `scripts/slurm_cfzo_grid.sh`
  - Slurm batch launcher for CF-ZO hyperparameter sweeps.
  - Produces per-run checkpoints and summary outputs.

## 5) Overlay installer
- `install_into_cobra1115.sh`
  - Copies all overlay files into an existing `cobra_1115` tree.
  - Saves original files into `.cfzo_backup_<timestamp>/`.
