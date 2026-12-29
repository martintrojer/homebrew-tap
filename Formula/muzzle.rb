class Muzzle < Formula
  desc "Per-host admission for heavy commands, with a self-tuning run log"
  homepage "https://github.com/mu-crew/muzzle"
  version "0.5.4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/mu-crew/muzzle/releases/download/v0.5.4/muzzle-v0.5.4-aarch64-apple-darwin.tar.gz"
    sha256 "02d7a908c384ac486288e3e58ae78aaaebea68d64fda1b95c318029c547cb526"
  end

  on_linux do
    on_intel do
      url "https://github.com/mu-crew/muzzle/releases/download/v0.5.4/muzzle-v0.5.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5d103fa9d420a0cd50294d00621267e9324ce38e07727f07482fbc85ec503d1"
    end

    on_arm do
      url "https://github.com/mu-crew/muzzle/releases/download/v0.5.4/muzzle-v0.5.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "daadf40b9b39dafef880923c053fb8d92f6a69059b3cf7fda92a3f8b5098dc1b"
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
