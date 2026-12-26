class Hl7 < Formula
  desc "Read, query, check, edit, convert, and fake HL7 v2 messages"
  homepage "https://hl7-rust.github.io/"
  version "0.6.1"
  license any_of: [
    "MIT",
    "Apache-2.0",
    "BSD-3-Clause",
    "GPL-2.0-only",
    "GPL-3.0-only",
    "OGL-UK-3.0",
    "CC-BY-SA-4.0",
  ]

  bottle do
    root_url "https://github.com/hl7-rust/homebrew-tap/releases/download/hl7-0.6.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "f538ec36c7a282c668504f36a0f7f215f57a0e1b3a7a70ab0492f64a13e39e3a"
    sha256 cellar: :any_skip_relocation, big_sur:       "de03a58ad8a84f37a49b053a1e30333beca7896d775104de4c53b61bf1303f9c"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "bee5a31088e5b871fd4ab21d40952260ec37a7cd0c7c41ea19c83edd0594caf2"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "24e1f693d51635087fc1672c89effc590a7e500ccb72fec3dbe06c179a7d45af"
  end

  on_macos do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.6.1/hl7-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "094b3eec36d43f58f785b678be47ae8e4805fe871e74ef8ffb7507fa9e4216a0"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.6.1/hl7-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "bc526515f7fe8d81ce44cfaae77d768288310c3c6c60764d75ec67b64da91c2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.6.1/hl7-0.6.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "25d76260ca1c8d2f05c0ffcc0fa228dee90355313c8434edea8235a5f14f6ab2"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.6.1/hl7-0.6.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "27b65c2b0bbdd2693495719148803234f6822e90c83d7eea2c54f1d55f82dba3"
    end
  end

  def install
    bin.install "hl7"
  end

  test do
    message = "MSH|^~\\&|A|B|C|D|20260101000000||ADT^A01|1|P|2.5\rPID|1||123\r"
    assert_equal "123", pipe_output("#{bin}/hl7 v2 --query PID-3", message, 0).strip
    assert_match "HL7-FAKE", shell_output("#{bin}/hl7 fake --seed 1")
  end
end
