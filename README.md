# cobra_1115 CF-ZO Add-on

This repository contains CF-ZO related changes extracted from `cobra_1115`.

## Included files
- `cobra/models/mamba/mamba_cfzo.py`
- `cobra/models/mamba/modeling_mamba.py`
- `cobra/models/backbones/llm/mamba.py`
- `cobra/models/vlms/cobra.py`
- `cobra/training/optimizer/__init__.py`
- `cobra/training/optimizer/cf_zo.py`
- `scripts/offline_calibration.py`
- `scripts/slurm_cfzo_grid.sh`

## Install into an existing `cobra_1115`
```bash
bash install_into_cobra1115.sh /path/to/cobra_1115
```

The installer will:
- copy files into the target tree
- create timestamped backups under `.cfzo_backup_<timestamp>/`

## Enable CF-ZO Mamba runtime
```bash
export COBRA_USE_CFZO_MAMBA=1
```
