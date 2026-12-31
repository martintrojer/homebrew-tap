class Mdroots < Formula
  desc "Markdown and org language server and CLI with zero-config root discovery"
  homepage "https://github.com/martintrojer/mdroots"
  version "0.4.4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/martintrojer/mdroots/releases/download/v0.4.4/mdroots-v0.4.4-aarch64-apple-darwin.tar.gz"
    sha256 "4c04227a7b7bb9cf06936cb73d27ea5fe49953563eb7f6519d87d8fd14c472db"
  end

  on_linux do
    on_intel do
      url "https://github.com/martintrojer/mdroots/releases/download/v0.4.4/mdroots-v0.4.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dfc78e87eaf24930df780560dc4d3edc1e8d3c9bcd9a3bc05d00a3c63d96832e"
    end

    on_arm do
      url "https://github.com/martintrojer/mdroots/releases/download/v0.4.4/mdroots-v0.4.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aabba8a684e6b3fc99feb4e6484ce54a79a30202f3be43912be8fe9e1bc54ced"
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
