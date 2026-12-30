class Mdroots < Formula
  desc "Markdown and org language server and CLI with zero-config root discovery"
  homepage "https://github.com/martintrojer/mdroots"
  version "0.4.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/martintrojer/mdroots/releases/download/v0.4.3/mdroots-v0.4.3-aarch64-apple-darwin.tar.gz"
    sha256 "c34c7e16c7777bfd15db9499c75d3948be7253dcb53e3dc8f64ba823c82050ec"
  end

  on_linux do
    on_intel do
      url "https://github.com/martintrojer/mdroots/releases/download/v0.4.3/mdroots-v0.4.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c79c2b9cd009716d092009bde0ff1993920764b0441101a7093f4a3cefcf1a70"
    end

    on_arm do
      url "https://github.com/martintrojer/mdroots/releases/download/v0.4.3/mdroots-v0.4.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "faa7ac08f1ba5c8fee7dc64466b10eb70ba8f7aa3030174c878c92430d789397"
    end
  end

  def install
    bin.install "mdroots"
    doc.install "README.md" if File.exist?("README.md")
    doc.install "CHANGELOG.md" if File.exist?("CHANGELOG.md")
    prefix.install "LICENSE" if File.exist?("LICENSE")
    prefix.install "licenses" if Dir.exist?("licenses")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdroots --version")
  end
end
