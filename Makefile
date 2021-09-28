SHELL := /bin/bash
IMAGE_REPO ?= registry.aldidevops.com/containerized-applications/ci-images/iac
IMAGE_VERSION ?= latest
DOCKER_CMD = docker run --rm -it -w "/data" -v $(shell pwd):/data ${IMAGE_REPO}:${IMAGE_VERSION}

.PHONY: all docker-login readme tf-fmt tf-validate checkov clean

all: docker-login readme tf-fmt tf-init tf-validate checkov

docker-login:
	$(info Logging in to the GitLab Container Registry)
	docker login registry.aldidevops.com

docker-prepare:
ifndef USE_LOCAL_IMAGE
	$(info Fetching iac container image)
	docker pull ${IMAGE_REPO}:${IMAGE_VERSION}
endif

readme: docker-prepare
	$(info Updating README.md file)
	${DOCKER_CMD} terraform-docs .

tf-fmt: docker-prepare
	$(info Reformating terraform configuration)
	${DOCKER_CMD} terraform fmt -recursive

tf-init: docker-prepare
	$(info Initialising terraform configuration)
	${DOCKER_CMD} terraform init -backend=false

tf-validate: tf-init
	$(info Validating terraform configuration)
	${DOCKER_CMD} terraform validate

checkov: docker-prepare
	$(info Analysing terraform configuration using checkov)
	${DOCKER_CMD} checkov --directory . --quiet --compact --soft-fail

clean:
	$(info Cleaning up docker image)
	rm -rf .terraform
	rm -rf .terraform.lock.hcl
