class Hl7 < Formula
  desc "Read, query, check, edit, convert, and fake HL7 v2 messages"
  homepage "https://hl7-rust.github.io/"
  version "0.9.0"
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
    root_url "https://github.com/hl7-rust/homebrew-tap/releases/download/hl7-0.9.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "9f3b5e08534586d449d4776e1655d7ce164d02b43a3a5408a4ee0b7739f35c19"
    sha256 cellar: :any_skip_relocation, big_sur:       "b097aec4c24fd6191e802578f1753aff3cb268c1bf25393ebb7b450a27ad117b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "3f496269e5dc456f9a8e2921f69307a7d22b69061af5ff53c629a2b2306c7cd1"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "5fd3292a2425c1b0f200726023d124795fe097676830895e8aa2ebde7e542463"
  end

  on_macos do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.9.0/hl7-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "6f400418a26c5b958ae2dd3f49166ef52fe6326c09816d67d5f3cd3f0946191f"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.9.0/hl7-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "fb1a3aa22a0c5b07e9bb2246101b56c00fd86ff15aa6f066b3e3ad94644bbef3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.9.0/hl7-0.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e28eafe52bd422f3f13a6f784cc3c834c48001c00cb6959223f1d63f6750359d"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.9.0/hl7-0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "635add9d30200cc817941dc4ace88d14266fd1f477ab0f4ffea0c593d95bc6b9"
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
