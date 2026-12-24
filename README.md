# Aventine Labs Homebrew Tap

Official Homebrew formulae for Aventine Labs open-source CLI tools.

## Usage

```bash
brew tap aventine-labs/tap
brew install pdf-veil-scan
brew install testudo-jmx
brew install aegis-sca
brew install aegiscert
brew install specula-flame a3-ct
```

## Available Formulae

| Formula | Version | Description | Repository |
| :--- | :---: | :--- | :--- |
| `pdf-veil-scan` | `0.2.1` | Zero-dependency safe Rust scanner for hidden PDF prompt injections & structural layers | [aventine-labs/pdf-veil-scan](https://github.com/aventine-labs/pdf-veil-scan) |
| `testudo-jmx` | `2.0.0` | Zero-JVM native C++20 execution engine for Apache JMeter (`.jmx`) plans | [aventine-labs/testudo-jmx](https://github.com/aventine-labs/testudo-jmx) |
| `aegis-sca` | `0.1.0` | Zero-dependency `<100us` local-first OSV/MAL/KEV/EPSS mmap SCA scanner | [aventine-labs/aegis-sca](https://github.com/aventine-labs/aegis-sca) |
| `aegiscert` | `1.1.0` | Standalone Rocq-verified offline verifier for `.acert`, LRAT, VIPR, Metamath, DSSE & Lean 4 audits | [aventine-labs/aegiscert](https://github.com/aventine-labs/aegiscert) |
| `specula-flame a3-ct` | `0.1.0` | Zero-dependency compiled-binary constant-time crypto verifier (disasm + dudect + SARIF) | [aventine-labs/specula-flame a3-ct](https://github.com/aventine-labs/specula-flame a3-ct) |

## Updating Formula Checksums After a GitHub Release

After tagging a release on GitHub and waiting for `release.yml` to publish `SHA256SUMS`:

```bash
./scripts/update_sha256.sh pdf-veil-scan 0.2.1
./scripts/update_sha256.sh testudo-jmx 2.0.0
./scripts/update_sha256.sh aegis-sca 0.1.0
./scripts/update_sha256.sh aegiscert 1.1.0
./scripts/update_sha256.sh specula-flame a3-ct 0.1.0
```
