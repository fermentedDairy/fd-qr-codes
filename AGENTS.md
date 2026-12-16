# AGENTS.md

Instructions for working in this repo.

## What this is

A **Maven parent aggregator** project (Java). The parent itself holds no sources; all code lives in
child modules. A single example module (`demo`) ships with every checkout so you can run a full lint
build immediately. Child modules live in subdirectories listed in the root `<modules>`.

Linting is wired into the parent's `<pluginManagement>` as two rules that both **fail the build**:

| Tool | Phase | What it catches | Config file |
|------|-------|-----------------|-------------|
| Checkstyle (`maven-checkstyle-plugin` 3.5.0, core 9.3) | `verify` | style/formatting (indentation, whitespace, magic numbers, imports, etc.) | `checkstyle.xml` at repo root |
| PMD (`maven-pmd-plugin` 3.28.0, engine 7.17.0) | `test` | code smells (`UnusedPrivateField`, `SystemPrintln`, short names, dead code, …) | `.pmd.ruleset.xml` at repo root |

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

JUnit 5 and Logback versions are declared as properties (`junit.version`, `logback.version`) but not
added to any dependency yet — wire them into a module when you add one. Codegen/formatters are also
unwired; enable them per-module when needed.

### Opting a child module into Checkstyle + PMD

`<pluginManagement>` in the **parent** only pins versions/config — it does *not* bind the plugins to
the lifecycle. A child must reference each plugin explicitly (with an execution) for enforcement to
run. The bundled `demo/` module shows exactly this pattern; copy it verbatim when adding another
module that should be linted:

```xml
<!-- demo/pom.xml -->
<build>
    <plugins>
        <plugin>
            <groupId>org.apache.maven.plugins</groupId>
            <artifactId>maven-checkstyle-plugin</artifactId>
        </plugin>
        <plugin>
            <groupId>org.apache.maven.plugins</groupId>
            <artifactId>maven-pmd-plugin</artifactId>
        </plugin>
    </plugins>
</build>
```

Both rules load their config from files at the **repo root**: `checkstyle.xml` and `.pmd.ruleset.xml`.
Because `<configLocation>` resolves relative to each module's basedir during a reactor build, keep those
files at the repo root (do **not** drop copies next to a module's sources). If you want a module to skip
linting, simply omit the two `<plugin>` entries above — its build won't run either rule.

## Adding a child module

See `README.md`. In short: create the folder + its own `pom.xml` inheriting the parent, then register
it in the root `<modules>` section (`demo` is registered there today as the example module).

## Gotchas

- **Active JDK.** This machine uses sdkman; `java -version` currently reports Homebrew's OpenJDK **27**,
  not the intended build target. Java **25.0.2** (`~/.sdkman/candidates/java/25.0.2-tem`) is installed for use.
  Set `JAVA_HOME=/home/edward-cheesman/.sdkman/candidates/java/25.0.2-tem` (or switch sdkman) so Maven builds
  against 25 — matching `pom.xml`'s `maven.compiler.release=25` and IDEA's JDK 25.
- There is no CI, pre-commit hook, or task runner config here — don't look for one.
- No other instruction files exist (`CLAUDE.md`, `.cursorrules`, `.github/copilot-instructions.md`).
