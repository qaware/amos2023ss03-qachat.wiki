SHELL := /bin/bash
IMAGE_VERSION ?= latest
DOCKER_CMD = docker run --rm -it -w "/data" -v $(shell pwd):/data iac:${IMAGE_VERSION}

.PHONY: all docker-prepare readme tf-fmt tf-validate checkov clean

all: readme tf-fmt tf-init tf-validate checkov

docker-prepare:
	$(info Logging in to the GitLab Container Registry)
	docker login registry.aldidevops.com
	$(info Fetching iac container image)
	docker pull registry.aldidevops.com/containerized-applications/ci-images/iac:${IMAGE_VERSION}
	docker tag registry.aldidevops.com/containerized-applications/ci-images/iac:${IMAGE_VERSION} iac:${IMAGE_VERSION}

readme:
	$(info Updating README.md file)
	${DOCKER_CMD} terraform-docs .

tf-fmt:
	$(info Reformating terraform configuration)
	${DOCKER_CMD} terraform fmt -recursive

tf-init:
	$(info Initialising terraform configuration)
	${DOCKER_CMD} terraform init -backend=false

tf-validate: tf-init
	$(info Validating terraform configuration)
	${DOCKER_CMD} terraform validate

checkov:
	$(info Analysing terraform configuration using checkov)
	${DOCKER_CMD} checkov --directory . --quiet --compact --soft-fail

clean:
	$(info Cleaning up docker image)
	rm -rf .terraform
	rm -rf .terraform.lock.hcl
