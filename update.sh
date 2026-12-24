#!/bin/sh
# Write Formula/hl7.rb, and its bottles in bottles/<version>/, from a release's
# prebuilt binaries. It publishes nothing; README.md has the steps.
# Usage: ./update.sh <version>
# The release-binaries workflow in hl7-rust must have finished for the tag.
#
# Without a bottle, Homebrew treats the formula as a build from source, and
# refuses to install it on a Mac whose Command Line Tools are out of date.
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

# formula BOTTLE_BLOCK: the formula, with that block after the licence.
formula() {
	cat <<EOF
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
$1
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
}

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
bottles=bottles/$version
[ ! -e "$bottles" ] || { echo "already exists: $bottles" >&2; exit 1; }
mkdir -p "$tmp/bottles"
formula "" >"$tmp/hl7.rb"

# bottle TAG TARGET SHA256: write one bottle, and print its line of the formula.
# The archive names no user, and its files have a fixed date, so the same
# release always gives the same bottle.
bottle() {
	archive="$tmp/$2.tar.gz"
	curl -sSfL -o "$archive" "$base/hl7-$version-$2.tar.gz"
	printf '%s  %s\n' "$3" "$archive" | shasum -a 256 -c - >/dev/null || return 1
	keg="hl7/$version"
	mkdir -p "$tmp/$1/$keg/bin" "$tmp/$1/$keg/.brew"
	tar -xzf "$archive" -C "$tmp/$1/$keg"
	mv "$tmp/$1/$keg/hl7" "$tmp/$1/$keg/bin/hl7"
	cp "$tmp/hl7.rb" "$tmp/$1/$keg/.brew/hl7.rb"
	find "$tmp/$1" -exec env TZ=UTC touch -t 202601010000 {} +
	file="$tmp/bottles/hl7-$version.$1.bottle.tar.gz"
	# COPYFILE_DISABLE keeps macOS metadata out of the archive.
	COPYFILE_DISABLE=1 tar -cf "$tmp/$1.tar" --format ustar --uid 0 --gid 0 --uname "" --gname "" \
		-C "$tmp/$1" "$keg/.brew/hl7.rb" "$keg/LICENSE.md" "$keg/bin/hl7"
	gzip -9n <"$tmp/$1.tar" >"$file"
	printf '    sha256 cellar: :any_skip_relocation, %-14s "%s"\n' "$1:" "$(shasum -a 256 "$file" | cut -d ' ' -f 1)"
}

# Newer versions of macOS use the big_sur bottles too. The programs support
# macOS 11 and later on Arm (otool -l, minos), and earlier still on Intel.
{
	echo
	echo "  bottle do"
	echo "    root_url \"https://github.com/hl7-rust/homebrew-tap/releases/download/hl7-$version\""
	bottle arm64_big_sur aarch64-apple-darwin "$mac_arm"
	bottle big_sur x86_64-apple-darwin "$mac_intel"
	bottle arm64_linux aarch64-unknown-linux-musl "$linux_arm"
	bottle x86_64_linux x86_64-unknown-linux-musl "$linux_intel"
	echo "  end"
} >"$tmp/block"
formula "$(cat "$tmp/block")
" >"$tmp/new.rb"
mkdir -p bottles
mv "$tmp/bottles" "$bottles"
cp "$tmp/new.rb" Formula/hl7.rb
echo "Wrote Formula/hl7.rb and $bottles. Publish the bottles before pushing the formula."
