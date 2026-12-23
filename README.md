# hl7-rust Homebrew tap

Install the `hl7` command from [hl7-rust](https://github.com/hl7-rust/hl7-rust):

```sh
brew install hl7-rust/tap/hl7
```

Upgrade with `brew upgrade hl7`.

The formula installs prebuilt binaries for macOS and Linux, on Arm and Intel.

To release a new version, push its `hl7-cli-v<version>` tag, wait for the
`release-binaries` workflow in hl7-rust, then run `./update.sh <version>`.

---

HL7®, and FHIR® are the registered trademarks of Health Level Seven
International and their use of these trademarks does not constitute an
endorsement by HL7.
