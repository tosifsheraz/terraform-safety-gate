# Terraform Safety Gate

![Docker Build & Push](https://github.com/tosifsheraz/terraform-safety-gate/actions/workflows/docker.yml/badge.svg)
![Test Action](https://github.com/tosifsheraz/terraform-safety-gate/actions/workflows/test.yml/badge.svg)
![GitHub Release](https://img.shields.io/github/v/release/tosifsheraz/terraform-safety-gate)

A lightweight composite GitHub Action that validates Terraform code (`fmt` and `validate`) before changes are merged.

## Usage

```yaml
name: Terraform CI
on: [push, pull_request]
jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: hashicorp/setup-terraform@v3
      - name: Run Terraform Safety Gate
        id: gate
        uses: tosifsheraz/terraform-safety-gate@v1.0.0
        with:
          working-directory: '.'
          fail-on-format: 'true'
      - name: Print status
        run: echo "Status: ${{ steps.gate.outputs.status }}"
```

## Inputs
| Input | Description | Required | Default |
|---|---|---|---|
| `working-directory` | Path to Terraform root module | No | `.` |
| `fail-on-format` | Fail if `terraform fmt` finds unformatted files | No | `true` |

## Outputs
| Output | Description |
|---|---|
| `status` | Validation gate result (`pass` / `fail`) |
