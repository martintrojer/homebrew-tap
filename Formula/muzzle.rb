class Muzzle < Formula
  desc "Per-host admission for heavy commands, with a self-tuning run log"
  homepage "https://github.com/mu-crew/muzzle"
  version "0.5.5"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/mu-crew/muzzle/releases/download/v0.5.5/muzzle-v0.5.5-aarch64-apple-darwin.tar.gz"
    sha256 "53dd91015dcc7d10093d26f307a4c0bb987007eac696c70099f4a0a67a4e0ad1"
  end

  on_linux do
    on_intel do
      url "https://github.com/mu-crew/muzzle/releases/download/v0.5.5/muzzle-v0.5.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d7a32f562c1b6d8e43ada0d27be113f1880cb22bbcacec1c34fb0cb4b793225"
    end

    on_arm do
      url "https://github.com/mu-crew/muzzle/releases/download/v0.5.5/muzzle-v0.5.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "64c4c38fe516d100c0c1defb8a7891eb2f2f9e8da3f5a5a5db665c07772261f6"
    end
  end

  def install
    bin.install "muzzle"
    doc.install "README.md" if File.exist?("README.md")
    doc.install "CHANGELOG.md" if File.exist?("CHANGELOG.md")
    prefix.install "LICENSE" if File.exist?("LICENSE")
    prefix.install "licenses" if Dir.exist?("licenses")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/muzzle --version")
  end
end
