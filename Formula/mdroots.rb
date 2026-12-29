class Mdroots < Formula
  desc "Markdown and org language server and CLI with zero-config root discovery"
  homepage "https://github.com/martintrojer/mdroots"
  version "0.4.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/martintrojer/mdroots/releases/download/v0.4.2/mdroots-v0.4.2-aarch64-apple-darwin.tar.gz"
    sha256 "e5adb84dc11cbd04feab1839d9a65e50d92cf43365868283e9e49c58082fbf05"
  end

  on_linux do
    on_intel do
      url "https://github.com/martintrojer/mdroots/releases/download/v0.4.2/mdroots-v0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "df995b696dc3b2bff95bb4e8850d50696543836f1c8b5224d64d02bad9836fa5"
    end

    on_arm do
      url "https://github.com/martintrojer/mdroots/releases/download/v0.4.2/mdroots-v0.4.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d77cc1f8316d3d4ff596dc798d6664507f5a4e7ff0bfe27bfceb0b6bff9c0ccf"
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
