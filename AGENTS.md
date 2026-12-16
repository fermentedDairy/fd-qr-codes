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

### Makefile (optional)

A thin wrapper over the Maven wrapper lives at the repo root; each recipe pins JAVA_HOME to Java 25:

```bash
make help      # list targets
make compile   # compile only
make test      # run tests
make build     # mvn install (into local repo)
make clean     # remove target/
make module-build module=<artifactId>   # single module + its deps (-am)
```

There are no tests, linters, formatters, typecheckers, or codegen wired up yet. JUnit 5 and
Logback versions are declared as properties (`junit.version`, `logback.version`) but not added to
any dependencies — wire them into a module when you add one.

## Adding a child module

See `README.md`. In short: create the folder + its own `pom.xml` inheriting the parent, then register
it in the root `<modules>` section. The parent has no `<modules>` block currently — add one.

## Gotchas

- **Active JDK.** This machine uses sdkman; `java -version` currently reports Homebrew's OpenJDK **27**,
  not the intended build target. Java **25.0.2** (`~/.sdkman/candidates/java/25.0.2-tem`) is installed for use.
  Set `JAVA_HOME=/home/edward-cheesman/.sdkman/candidates/java/25.0.2-tem` (or switch sdkman) so Maven builds
  against 25 — matching `pom.xml`'s `maven.compiler.release=25` and IDEA's JDK 25.
- There is no CI, pre-commit hook, or task runner config here — don't look for one.
- No other instruction files exist (`CLAUDE.md`, `.cursorrules`, `.github/copilot-instructions.md`).
