class Mule < Formula
  desc "Durable remote SSH jobs, files and agent tools"
  homepage "https://github.com/mu-crew/mule"
  version "0.8.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/mu-crew/mule/releases/download/v0.8.3/mule-v0.8.3-aarch64-apple-darwin.tar.gz"
    sha256 "6d4d60cb3b0c358725d830d9a33f101a902d9c00b025f241ddca308ff8bb639e"
  end

  on_linux do
    on_intel do
      url "https://github.com/mu-crew/mule/releases/download/v0.8.3/mule-v0.8.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c153dade466c375327e30db7cf9071289723aeb9fa1fc9d11030896d833900b8"
    end

    on_arm do
      url "https://github.com/mu-crew/mule/releases/download/v0.8.3/mule-v0.8.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4c17f026618e54f0b8cec4b16f4f26d149b2ff6cdabef012f94e1d3e32900103"
    end
  end

  def install
    bin.install "mule"
    doc.install "README.md" if File.exist?("README.md")
    doc.install "CHANGELOG.md" if File.exist?("CHANGELOG.md")
    prefix.install "LICENSE" if File.exist?("LICENSE")
    prefix.install "licenses" if Dir.exist?("licenses")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mule --version")
  end
end
