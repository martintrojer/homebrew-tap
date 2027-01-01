class Carddown < Formula
  desc "Spaced repetition flashcards for your markdown notes"
  homepage "https://github.com/martintrojer/carddown"
  version "0.4.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/martintrojer/carddown/releases/download/v0.4.2/carddown-v0.4.2-aarch64-apple-darwin.tar.gz"
    sha256 "f8439b3456cd737aab63259f67bbfcc483b3c93188886ae9e1e91ae57d368466"
  end

  on_linux do
    on_intel do
      url "https://github.com/martintrojer/carddown/releases/download/v0.4.2/carddown-v0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "78d604aea005f30a08592f100c410fb2a7dfe020d4180e56a375013118fabb66"
    end

    on_arm do
      url "https://github.com/martintrojer/carddown/releases/download/v0.4.2/carddown-v0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7785d47090f186c57c0399e7a9d76184f5995e97f36ab45e38ca2c8af95d83bd"
    end
  end

  def install
    bin.install "carddown"
    doc.install "README.md" if File.exist?("README.md")
    doc.install "CHANGELOG.md" if File.exist?("CHANGELOG.md")
    prefix.install "LICENSE" if File.exist?("LICENSE")
    prefix.install "licenses" if Dir.exist?("licenses")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/carddown --version")
  end
end
