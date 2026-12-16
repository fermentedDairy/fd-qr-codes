# fd-qr-codes

A multi-module [Maven](https://maven.apache.org/) project (Java).

## Layout

This repository uses a single **parent aggregator POM**. Child modules are added as
subdirectories listed in `<modules>` inside `pom.xml`.

```
fd-qr-codes/
├── pom.xml          # parent aggregator (packaging = pom)
└── <module-name>/   # e.g. qr-core, qr-service  (jar modules go here)
    ├── pom.xml
    └── src/main/java/...
```

### Adding a new child module

1. Create the folder for the module, e.g. `mkdir qr-service && cd qr-service`.
2. Add its own `pom.xml` that inherits from the parent:

   ```xml
   <project ...>
       <modelVersion>4.0.0</modelVersion>
       <parent>
           <groupId>org.fermented.dairy</groupId>
           <artifactId>fd-qr-codes</artifactId>
           <version>0.1.0-SNAPSHOT</version>
       </parent>
       <artifactId>qr-service</artifactId>
   </project>
   ```
3. Register it under `<modules>` in the root `pom.xml`.

## Build

```bash
mvn clean install
```

Both Checkstyle (phase `verify`) and PMD (phase `test`) are enforced on every child module via config
files at the repo root (`checkstyle.xml`, `.pmd.ruleset.xml`). To lint a new module, copy the plugin
block from `demo/pom.xml` — see `AGENTS.md`. Run the example module's full lint build with:

```bash
make build      # mvn install; fails if demo/ trips any Checkstyle or PMD rule
```
