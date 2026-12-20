# EdgeSentry Homebrew Tap

```bash
brew tap edgesentry/tap
```

## Formulae

| Formula | Description |
|---------|-------------|
| [`eds`](Formula/eds.rb) | EdgeSentry audit / IFC inspection CLI ([edgesentry-rs](https://github.com/edgesentry/edgesentry-rs)) |
| [`ontographia`](Formula/ontographia.rb) | Ontology → Intent → Cypher 25 CLI ([ontographia](https://github.com/edgesentry/ontographia)). Command: `otg`. |
| [`priora`](Formula/priora.rb) | Collect public robotics metadata into Parquet and query it as a local graph ([priora](https://github.com/edgesentry/priora)) |
| [`engraphia`](Formula/engraphia.rb) | Offline integrity and provenance checks for STEP, ReqIF, CalculiX, and QIF ([engraphia](https://github.com/edgesentry/engraphia)) |

### Install

```bash
brew install eds
brew install ontographia
otg --version
```

`brew install ontographia` installs the Rust CLI as **`otg`**.

### Supported platforms

Binary formulae ship pre-built releases for **macOS Apple Silicon** and **Linux x86_64**. Intel Mac and Linux arm64: use `cargo install ontographia-cli` or download assets from [Releases](https://github.com/edgesentry/ontographia/releases).
