class Hl7 < Formula
  desc "Read, query, check, edit, convert, and fake HL7 v2 messages"
  homepage "https://hl7-rust.github.io/"
  version "0.6.2"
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
    root_url "https://github.com/hl7-rust/homebrew-tap/releases/download/hl7-0.6.2"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "c7cd3f0997ee2d99779f32104808abe9ab801b130a855e1694fde7de35d42091"
    sha256 cellar: :any_skip_relocation, big_sur:       "4dc505c69e4c6cf4035c2fea0b28249a4cf07055b3f3fc5c3c3cb7b27bb9e054"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "bb4c4d4c65c3087159acb519a303382c62719d94c7b9a0dd39aaf5ca7ff81f64"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d86c04b09d8951ac5abbf6e90f62a5881027071113604aeda3ad8f26ba190186"
  end

  on_macos do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.6.2/hl7-0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "879749055ed95d27f843cdfcd6ab096d54027e5a832b99d63b94b2a5f80d63f3"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.6.2/hl7-0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "862514360e322c28ffc04de23a07c35f679b92641ae53b2e9edf5e251fafd739"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.6.2/hl7-0.6.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a2040cb6c1306a634e3893f9334a60ecff7f7f0934dfd3c1b18e9aafb3bda98d"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.6.2/hl7-0.6.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "49690899344d608d6ae37b1eb52827936283836288ea0dfd564b32755ddc4242"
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
