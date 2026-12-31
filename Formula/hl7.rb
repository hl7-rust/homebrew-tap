class Hl7 < Formula
  desc "Read, query, check, edit, convert, and fake HL7 v2 messages"
  homepage "https://hl7-rust.github.io/"
  version "0.8.0"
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
    root_url "https://github.com/hl7-rust/homebrew-tap/releases/download/hl7-0.8.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "3fc8358dd1e65a155343f1587b63036477e4ce612eecbd76e50477cff0d1c3e3"
    sha256 cellar: :any_skip_relocation, big_sur:       "2f1e10d5d9995b3a8a5af1c99694befdd3a683a38852fb6717959a48ce3e23be"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "b82a6a897cb5881156b17c3d8c11da6da01aff8f12c645ebfd1c77f62dde6eba"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c0d2870f83f61cdf5e218d8069e7de8d8936dd7590e1e7ba23fef5cd01953f73"
  end

  on_macos do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.8.0/hl7-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "c70bb73d5a55460f4684dc93580dde1451aa351caa4fed7fc1f83ec839ca3ec3"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.8.0/hl7-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "244b9590c087c33980677c458d5be8df3f7910771fb21760793a9d7ca6cc4d77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.8.0/hl7-0.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "faf9d6fa0bd83879e96aed1d49385f9e2c515f4fcc6e2bebdcd429fe708d8456"
    end
    on_intel do
      url "https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v0.8.0/hl7-0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0a55b7c799a33e412434c74c277fa572d1cab74e9d0b71c41e5003dc06e98f7f"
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
