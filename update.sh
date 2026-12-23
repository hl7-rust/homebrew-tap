#!/bin/sh
# Write Formula/hl7.rb for a release's prebuilt binaries.
# Usage: ./update.sh <version>
# The release-binaries workflow in hl7-rust must have finished for the tag.
set -eu
cd "$(dirname "$0")"
version=${1:?usage: ./update.sh <version>}
base="https://github.com/hl7-rust/hl7-rust/releases/download/hl7-cli-v$version"
sums=$(curl -sSfL "$base/SHA256SUMS")

sha() {
	s=$(printf '%s\n' "$sums" | awk -v f="hl7-$version-$1.tar.gz" '$2 == f { print $1 }')
	[ -n "$s" ] || { echo "no checksum for $1" >&2; exit 1; }
	printf '%s' "$s"
}
mac_arm=$(sha aarch64-apple-darwin)
mac_intel=$(sha x86_64-apple-darwin)
linux_arm=$(sha aarch64-unknown-linux-musl)
linux_intel=$(sha x86_64-unknown-linux-musl)

cat >Formula/hl7.rb <<EOF
class Hl7 < Formula
  desc "Read, query, check, edit, convert, and fake HL7 v2 messages"
  homepage "https://hl7-rust.github.io/"
  version "$version"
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
      url "$base/hl7-$version-aarch64-apple-darwin.tar.gz"
      sha256 "$mac_arm"
    end
    on_intel do
      url "$base/hl7-$version-x86_64-apple-darwin.tar.gz"
      sha256 "$mac_intel"
    end
  end

  on_linux do
    on_arm do
      url "$base/hl7-$version-aarch64-unknown-linux-musl.tar.gz"
      sha256 "$linux_arm"
    end
    on_intel do
      url "$base/hl7-$version-x86_64-unknown-linux-musl.tar.gz"
      sha256 "$linux_intel"
    end
  end

  def install
    bin.install "hl7"
  end

  test do
    message = "MSH|^~\\\\&|A|B|C|D|20260101000000||ADT^A01|1|P|2.5\\rPID|1||123\\r"
    assert_equal "123", pipe_output("#{bin}/hl7 v2 --query PID-3", message, 0).strip
    assert_match "HL7-FAKE", shell_output("#{bin}/hl7 fake --seed 1")
  end
end
EOF
