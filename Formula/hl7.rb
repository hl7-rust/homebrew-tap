class Hl7 < Formula
  desc "Read, query, check, edit, convert, and fake HL7 v2 messages"
  homepage "https://hl7-rust.github.io/"
  version "0.5.0"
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
    root_url "https://github.com/hl7-rust/homebrew-tap/releases/download/hl7-0.5.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "a6339e024fe1e7b7679a75291d9b96a8bda0a32dcbc7b51d313396418e68c32b"
    sha256 cellar: :any_skip_relocation, big_sur:       "706722efbd95438463cd362bc0d9d11b29508383aab74cfbf55ca327891fe68d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f8f3af97d0cac1b2df139c8dbb0d540665c9bcb2552cb7a041be4bb490e5151a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "32b08984fe71ba788d12ca04d19c3a9cfbbc24edc43ff6b9900dcf33903d0d32"
  end

  on_macos do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.5.0/hl7-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "9bafa054d6bce52e27dfb0d85990368f69e4b9ff2ea9b27ff5717e764c7ac154"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.5.0/hl7-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "200d4200dcf7b474583823981e624045a22e32d17929a10c572c5fb0c308d4fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.5.0/hl7-0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "271194cf00d8b18bc57d215b7efa30c478ab42e3030a9d794b6f0b55108a8f30"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.5.0/hl7-0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fb5f854301e3e4e1288fb4239fa70e666d5f372bd8771baf971fde8ff823a69c"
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
