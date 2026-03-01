# cobra_1115 CF-ZO Add-on

This repo is an overlay package that extracts CF-ZO related changes from `cobra_1115`.
It is designed to be copied into an existing Cobra codebase with one installer script.

## What this adds
- CF-ZO-aware Mamba implementation (`mamba_scale` parameter and logging hooks)
- Offline calibration entrypoint for CF-ZO scale search
- CF-ZO grid search Slurm launcher
- Compatibility updates for loading legacy checkpoints that do not contain `mamba_scale`

## Fast install into an existing `cobra_1115`
```bash
bash install_into_cobra1115.sh /abs/path/to/cobra_1115
```

Installer behavior:
- copies CF-ZO files into target tree
- creates timestamped backups at `.cfzo_backup_<timestamp>/`

## Runtime switch
Enable CF-ZO Mamba path:
```bash
export COBRA_USE_CFZO_MAMBA=1
```

## AI-oriented docs
- `docs/AI_CODE_MAP.md`: where each file fits in the pipeline
- `docs/CFZO_WORKFLOW.md`: calibration workflow and expected artifacts

## Included files
- `cobra/models/mamba/mamba_cfzo.py`
- `cobra/models/mamba/modeling_mamba.py`
- `cobra/models/backbones/llm/mamba.py`
- `cobra/models/vlms/cobra.py`
- `cobra/training/optimizer/__init__.py`
- `cobra/training/optimizer/cf_zo.py`
- `scripts/offline_calibration.py`
- `scripts/slurm_cfzo_grid.sh`
