class Hl7 < Formula
  desc "Read, query, check, edit, convert, and fake HL7 v2 messages"
  homepage "https://hl7-rust.github.io/"
  version "0.4.0"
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
    root_url "https://github.com/hl7-rust/homebrew-tap/releases/download/hl7-0.4.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "24bbbeca4269b7a2c766faff88f01e3b3d3306b62fc220fb07a631a89be01037"
    sha256 cellar: :any_skip_relocation, big_sur:       "80cad88d16b21863b4df8531291acd33e883a99bdf624934733ddfb0c54666a2"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "7d181d016f9f92d65a96ec23d744401582c29fb416802f90e72d91918f2397ee"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c7bfcfbd477ba6d94c477015f06aa0b5076e618ee4e8b622793005e92efed807"
  end

  on_macos do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.4.0/hl7-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "1a4b5579e6d7fd8ce17a9532cd6fca46689096cc79859b0ca3f0627e9c428b8f"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.4.0/hl7-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "6443ed28dfd56bbc34458c96737fecfc74d22ce2d70a643f251f4f23ac4b2d00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.4.0/hl7-0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c0cd672e15834ff35b973ba6c662492b3b2f5614bf6d15531185a0dd872170f3"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.4.0/hl7-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8f7cc20b9335cdc79241cca6b8ae81508595d68c6e2744472a8702e9f22ea4d0"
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
