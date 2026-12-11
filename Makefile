SERVICES := dev node php csharp python go rust

.DEFAULT_GOAL := help

.PHONY: help env env-dev env-node env-php env-csharp env-python env-go env-rust

help:
	@printf '%s\n' 'Available targets:'
	@printf '  %-16s %s\n' 'make help' 'Show this help message.'
	@printf '  %-16s %s\n' 'make env' 'Create root and service .env files for every service.'
	@printf '  %-16s %s\n' 'make env-dev' 'Create root .env and docker/dev/.env files.'
	@printf '  %-16s %s\n' 'make env-node' 'Create root .env and docker/node/.env files.'
	@printf '  %-16s %s\n' 'make env-php' 'Create root .env and docker/php/.env files.'
	@printf '  %-16s %s\n' 'make env-csharp' 'Create root .env and docker/csharp/.env files.'
	@printf '  %-16s %s\n' 'make env-python' 'Create root .env and docker/python/.env files.'
	@printf '  %-16s %s\n' 'make env-go' 'Create root .env and docker/go/.env files.'
	@printf '  %-16s %s\n' 'make env-rust' 'Create root .env and docker/rust/.env files.'

env:
	@./bin/env $(SERVICES)

env-dev:
	@./bin/env dev

env-node:
	@./bin/env node

env-php:
	@./bin/env php

env-csharp:
	@./bin/env csharp

env-python:
	@./bin/env python

env-go:
	@./bin/env go

env-rust:
	@./bin/env rust
