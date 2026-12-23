class Hl7 < Formula
  desc "Read, query, check, edit, convert, and fake HL7 v2 messages"
  homepage "https://hl7-rust.github.io/"
  version "0.3.0"
  license any_of: [
    "MIT",
    "Apache-2.0",
    "BSD-3-Clause",
    "GPL-2.0-only",
    "GPL-3.0-only",
    "OGL-UK-3.0",
    "CC-BY-SA-4.0",
  ]

  on_macos do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.3.0/hl7-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "a56ea98bb28d6a3558d0072fd548e0c88f1b09e341790a01e8284687a4f4aad8"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.3.0/hl7-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "c86ede9dfcf0a6e3d9285b0c2cc38ace2366f86eb8e11257eab5f43319821381"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.3.0/hl7-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "12971c4bc7ca096852036783389648493f706fbf4f87087fa529f1fb1e855be0"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.3.0/hl7-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6b03aa97066cb53ff09ea472fb9ec9dc3b9b1aa8944afadc0e3eb2939298925f"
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
