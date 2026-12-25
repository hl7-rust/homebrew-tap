class Hl7 < Formula
  desc "Read, query, check, edit, convert, and fake HL7 v2 messages"
  homepage "https://hl7-rust.github.io/"
  version "0.6.0"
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
    root_url "https://github.com/hl7-rust/homebrew-tap/releases/download/hl7-0.6.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "55668c73a6ae4521599afdf492735124b0ad6c305ac10a95f5d0c0fc5c78b6f4"
    sha256 cellar: :any_skip_relocation, big_sur:       "4060b5e75c23cf0319ca3fca31f4dfe710838f5428e8226ea5c6033e57f6ade9"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "02202357f8045adf230231de83d1c3c3e7f14eef33130f74fbc157f0a59ef668"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "a97c8cf39fd7b19e881a715d21fc34c7250c48a27b01300addecae1048518390"
  end

  on_macos do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.6.0/hl7-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "521c2c1c9adfd145be965832b0ecf069606c51f9f4120a1cf81ebe42cb91caf9"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.6.0/hl7-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "6e4c2165245a50cb4608e2d986113b1af722bbf19b15527fbdf66a25e6bb9f7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.6.0/hl7-0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0612816133a657b7035821d4460a818e65f0d26901bf6ece87d7a3894e3ac28c"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.6.0/hl7-0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "92054c09b98e9a8bd6bc2ba75d04d04e72089e14fff08318f0fdb1d53d62510f"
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
