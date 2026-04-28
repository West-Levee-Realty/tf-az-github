# =============================================================================
# Makefile -- tf-az-github West Levee Realty
# =============================================================================
# Usage:
#   make generate-tfvars
#   make init
#   make plan
#   make apply
#   make fmt
# =============================================================================

SHELL := /bin/bash
.DEFAULT_GOAL := help

CONFIG_PATH ?= west-levee-realty
export CONFIG_PATH

# ---------- Generate tfvars ----------

.PHONY: generate-tfvars
generate-tfvars: ## Generate terraform.auto.tfvars.json from config.json
	./scripts/generate-tfvars.sh

# ---------- Terraform operations ----------

.PHONY: init plan apply destroy fmt

init: generate-tfvars ## terraform init
	cd $(CONFIG_PATH)/terraform && terraform init

plan: generate-tfvars ## terraform plan (output tee'd to plan_output.txt)
	cd $(CONFIG_PATH)/terraform && terraform plan -no-color 2>&1 | tee plan_output.txt

apply: generate-tfvars ## terraform apply
	cd $(CONFIG_PATH)/terraform && terraform apply

destroy: generate-tfvars ## terraform destroy
	cd $(CONFIG_PATH)/terraform && terraform destroy

fmt: ## terraform fmt (recursive from repo root)
	terraform fmt -recursive .

# ---------- Help ----------

.PHONY: help
help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-25s\033[0m %s\n", $$1, $$2}'
