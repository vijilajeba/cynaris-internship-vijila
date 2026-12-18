# QuickBites Tiffin Service – Deployment Guide

## 1. Overview

This document explains how to set up and run the QuickBites Data Analytics project in a local development environment.

The project currently uses Python, Pandas, NumPy and Jupyter Notebook for data auditing and processing.

## 2. Prerequisites

Install the following software:

- Python 3.10 or later
- Visual Studio Code
- Python extension for VS Code
- Jupyter extension for VS Code
- Git (for version control)

## 3. Project Setup

### Step 1 – Open the Project

Open the `QuickBites_Tiffin_Service` folder in VS Code.

### Step 2 – Create a Virtual Environment

Open the integrated terminal and execute:

```bash
python -m venv .venv
```

### Step 3 – Activate the Environment

For Windows PowerShell:

```powershell
.\.venv\Scripts\Activate.ps1
```

### Step 4 – Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 5 – Select Python Kernel

1. Open `notebooks/01_data_audit.ipynb`.
2. Click Select Kernel.
3. Choose the project's `.venv` Python environment.

## 4. Running the Project

1. Ensure the raw CSV files are available in `data/raw/`.
2. Open `01_data_audit.ipynb`.
3. Select the correct Python kernel.
4. Execute the notebook cells using Run All.
5. Verify the outputs and processed files.

## 5. Output Files

The processed datasets are stored in:

`data/processed/`

Expected files:

- sales_cleaned.csv
- products_cleaned.csv
- customers_cleaned.csv
- valid_customers.csv
- invalid_customers.csv

## 6. Troubleshooting

### Python Environment Issues

If the Python kernel is unavailable, verify that the virtual environment is activated and the Jupyter dependencies are installed.

### Missing Dataset Errors

Verify that all raw CSV files exist in the expected `data/raw/` directory.

### Package Installation Errors

Run:

```bash
python -m pip install --upgrade pip
pip install -r requirements.txt
```

## 7. Deployment Status

**Current status:** Local development and notebook execution.

This project does not currently include a hosted application or production deployment. Future dashboard and forecasting modules may be deployed separately if required.

## 8. Maintenance

- Preserve original raw datasets.
- Keep processed datasets updated.
- Document changes to the analysis workflow.
- Maintain dependency information.
- Validate notebook execution after code changes.