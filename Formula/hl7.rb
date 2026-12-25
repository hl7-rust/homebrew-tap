class Hl7 < Formula
  desc "Read, query, check, edit, convert, and fake HL7 v2 messages"
  homepage "https://hl7-rust.github.io/"
  version "0.4.1"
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
    root_url "https://github.com/hl7-rust/homebrew-tap/releases/download/hl7-0.4.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6ea07d2e3615c87a153cb4feec8c87a0737d60ff488e047fb08ead10544027d0"
    sha256 cellar: :any_skip_relocation, big_sur:       "f74b6d6e08154ef43c6ee3e1b08c2eb5d404e8682bf27ca3be04b0acc2b2554b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "97bf1247e8b245a201748c4b556b1941362dc4da1b0a36fa3dfe74307724bfe8"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "7dfa4fa7686549983dac70513f2cd847ffa1cfcada5ff328ab122d66d24a55ce"
  end

  on_macos do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.4.1/hl7-0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "c501128a602b4fb114a792119cdb7939a154984e7f1044b8851c9e9e17a6f971"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.4.1/hl7-0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "a36223f5e8e2aa621cfad97e85ea5944bc234cf2ee61d1457b4d854b1b172ab1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.4.1/hl7-0.4.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9a27924272def712a514dd39ea169d22c1ae6dbf24727f7c27980473423231a1"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.4.1/hl7-0.4.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cdd2ebddef2d77fe1d14d64a5091a87e4f8b366f5fea79c0d84a810d089f81bb"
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
