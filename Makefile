#--------------------------
# xebro GmbH - WORKER - 1.0.0
#--------------------------

.PHONY:
DOCKER_RUN_WORKER=${DOCKER_COMPOSE} run --rm worker

WORKER_DIR := $(patsubst $(XO_ROOT_DIR)/%,./%,$(dir $(abspath $(lastword $(MAKEFILE_LIST)))))
WORKER_DIR_ABS := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))

WORKER := $(notdir $(patsubst %/,%,$(WORKER_DIR)))

worker.logs: ## Show docker logs
	@${DOCKER_COMPOSE} logs -f worker

worker.bash: ## Run bash
	@${DOCKER_RUN_WORKER} bash

worker.docker.build: ## Build the worker container
	@${DOCKER_COMPOSE} build worker --no-cache

worker.restart:
	$(call target_name,$@)
	@${DOCKER_COMPOSE} restart worker --no-deps

worker.config:
	@${DOCKER_COMPOSE} config

worker.install:
	$(call headline,"Installing worker")
	$(call ensure_file,${WORKER_DIR}supervisor/program.d/messenger.conf,${XO_CONFIG_DIR}/worker)

restart: worker.restart

install: worker.install

