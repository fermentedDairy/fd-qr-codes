# fd-qr-codes — build/test helpers around the Maven wrapper
# Requires Java 25 to be selected via JAVA_HOME (see AGENTS.md).

MVNW ?= ./mvnw
MVN_ARGS ?= -q --batch-mode

.PHONY: all build compile test clean help

all: build

## Build everything (install into local repo)
build:
	$(MVNW) $(MVN_ARGS) install

## Compile only
compile:
	$(MVNW) $(MVN_ARGS) compile

## Run tests
test:
	$(MVNW) $(MVN_ARGS) test

## Clean build output
clean:
	$(MVNW) $(MVN_ARGS) clean

## Build a single module (set module=<artifactId>)
# make module-build module=<artifactId>
module-build:
	$(MVNW) $(MVN_ARGS) -pl $(module) -am install

## List available targets
help:
	@grep -nE '^##' $(MAKEFILE_LIST) | \
	  sed 's/^## \(.*\): \(.*\)/\1 — \2/'
