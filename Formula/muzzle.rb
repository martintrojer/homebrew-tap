class Muzzle < Formula
  desc "Per-host admission for heavy commands, with a self-tuning run log"
  homepage "https://github.com/mu-crew/muzzle"
  version "0.5.6"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/mu-crew/muzzle/releases/download/v0.5.6/muzzle-v0.5.6-aarch64-apple-darwin.tar.gz"
    sha256 "ae08be845c588dd42dd457573918d27ae5bb39b66c92c39ba0c2e653488bd2d3"
  end

  on_linux do
    on_intel do
      url "https://github.com/mu-crew/muzzle/releases/download/v0.5.6/muzzle-v0.5.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "05fa82fb50bb165095d8da1349d1cbaedd123df9c9e88bec6eedc5974859c1f2"
    end

    on_arm do
      url "https://github.com/mu-crew/muzzle/releases/download/v0.5.6/muzzle-v0.5.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b8548c96c3fe5a4a604b6fa56198ca0d56c3b8bcd72914ed95a86724f0af97f1"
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
