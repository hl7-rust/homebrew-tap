# hl7-rust Homebrew tap

Install the `hl7` command from [hl7-rust](https://github.com/hl7-rust/hl7-rust):

```sh
brew install hl7-rust/tap/hl7
```

Upgrade with `brew upgrade hl7`.

The formula installs prebuilt binaries for macOS and Linux, on Arm and Intel.

To release a new version:

1. Push its `hl7-cli-v<version>` tag, and wait for the `release-binaries`
   workflow in hl7-rust.
2. `./update.sh <version>` writes the formula and its bottles.
3. `gh release create hl7-<version> bottles/<version>/* -R hl7-rust/homebrew-tap --title hl7-<version> --notes "Homebrew bottles for hl7 <version>."`
4. Commit and push `Formula/hl7.rb`, after step 3: it names files that must
   exist.
5. Check that `brew install hl7-rust/tap/hl7` says `Pouring`.

The bottles hold the same programs as the release. Without them, Homebrew
treats the formula as a build from source, and refuses to install it on a Mac
whose Command Line Tools are out of date.

---

HL7®, and FHIR® are the registered trademarks of Health Level Seven
International and their use of these trademarks does not constitute an
endorsement by HL7.
