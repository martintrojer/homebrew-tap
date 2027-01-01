class Vecgrep < Formula
  desc "Semantic grep — like ripgrep, but with vector search"
  homepage "https://github.com/martintrojer/vecgrep"
  version "0.10.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/martintrojer/vecgrep/releases/download/v0.10.2/vecgrep-v0.10.2-aarch64-apple-darwin.tar.gz"
    sha256 "7f7418192348f27b3aeb914a74bad47c9c43667ea9025d2ef25e69a0768db30e"
  end

  on_linux do
    on_intel do
      url "https://github.com/martintrojer/vecgrep/releases/download/v0.10.2/vecgrep-v0.10.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "78fad637d857feb211cb56306b220c273b09d1c0179940fced693f0026e8a149"
    end

    on_arm do
      url "https://github.com/martintrojer/vecgrep/releases/download/v0.10.2/vecgrep-v0.10.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d622e8a2a21ddffa0846241dd85e5bcc26d25f777b7045e307b1f0a687913ec3"
    end
  end

  def install
    bin.install "vecgrep"
    doc.install "README.md" if File.exist?("README.md")
    doc.install "CHANGELOG.md" if File.exist?("CHANGELOG.md")
    prefix.install "LICENSE" if File.exist?("LICENSE")
    prefix.install "licenses" if Dir.exist?("licenses")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vecgrep --version")
  end
end
