class Hl7 < Formula
  desc "Read, query, check, edit, convert, and fake HL7 v2 messages"
  homepage "https://hl7-rust.github.io/"
  version "0.3.1"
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
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.3.1/hl7-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "da7db933b0c6f69f3e0463d9badcfca5e79c05bc20ebf173e17aa611fe1de390"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.3.1/hl7-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "1b405865c2fd0496cc7a6dda75f29dba04a638a5713df53dbc752ea415522d4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.3.1/hl7-0.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d15d74d37efe8029a623f919e4872b2a5abbed1e8336b48a36be80f6fb7cc332"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.3.1/hl7-0.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a2dd0b85b15bb06e6f6f398bd6d04dac390accd8dbc720da93ab78a23feaefc2"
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
