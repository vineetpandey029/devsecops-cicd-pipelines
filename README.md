# DevSecOps CI/CD Pipelines

[![DevSecOps](https://img.shields.io/badge/DevSecOps-Multi--Stage_YAML-00D2FF?style=for-the-badge)](https://github.com/vineetpandey029/devsecops-cicd-pipelines)
[![Infracost](https://img.shields.io/badge/FinOps-Infracost_Gate-10B981?style=for-the-badge)](https://www.infracost.io/)

Reusable multi-stage YAML pipeline templates (`validate`, `security-scan`, `cost-estimation`, `apply`, `drift-detection`) + helper scripts.

```mermaid
flowchart LR
    VAL["1. Validate"] --> SEC["2. Security Scan"]
    SEC --> COST["3. Cost Estimation"]
    COST --> APPLY["4. OIDC Apply"]
    APPLY --> DRIFT["5. Drift Detection"]
```

## Quick Start
```bash
bash scripts/infracost-gate.sh infracost.json 500
```
