# AGENTS.md

Instructions for working in this repo.

## What this is

An empty **Maven parent aggregator** project (Java). Nothing compiles here yet — there are
no sources and no `<modules>` registered; the only thing under build control is the parent POM.
Child modules live in subdirectories listed in the root `<modules>`.

Coordinates: groupId `org.fermented.dairy`, artifactId `fd-qr-codes`, version `0.1.0-SNAPSHOT`.

## Commands

- Build everything: `mvn clean install`
- Compile only: `mvn compile`
- Test only: `mvn test`
- Single module once it exists: run from that module's directory, or `mvn -pl <artifactId> ...`

There are no tests, linters, formatters, typecheckers, or codegen wired up yet. JUnit 5 and
Logback versions are declared as properties (`junit.version`, `logback.version`) but not added to
any dependencies — wire them into a module when you add one.

## Adding a child module

See `README.md`. In short: create the folder + its own `pom.xml` inheriting the parent, then register
it in the root `<modules>` section. The parent has no `<modules>` block currently — add one.

## Gotchas

- **JDK mismatch.** `.idea/misc.xml` sets the IDE language level to **JDK 25** (project-jdk `temurin-25`),
  but `pom.xml` compiles with `maven.compiler.release=17`, and this machine has Java **26** via sdkman.
  Decide on a single release target and set it consistently across `pom.xml` and IDEA before writing code.
- There is no CI, pre-commit hook, or task runner config here — don't look for one.
- No other instruction files exist (`CLAUDE.md`, `.cursorrules`, `.github/copilot-instructions.md`).
