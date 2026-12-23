class Hl7 < Formula
  desc "Read, query, check, edit, convert, and fake HL7 v2 messages"
  homepage "https://hl7-rust.github.io/"
  version "0.2.0"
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
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.2.0/hl7-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "84d281f67c7ae6175e48e7abeab831843f3eb1be1c7740309192fb61dfcc3814"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.2.0/hl7-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "2c709d2e5ccebb0b65fea2b6de8ecac8d39c5d395568174f417ff0d9c78afe56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.2.0/hl7-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "eb34567504996e3300d82727a1c35ad754a184df6840aa5b3a0b7486ade4c09a"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.2.0/hl7-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b692a56da5ef69cf349c22516f77a46c44c3ba2c74cd871dcd862adb82a1ef5e"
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
