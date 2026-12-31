class Mule < Formula
  desc "Durable remote SSH jobs, files and agent tools"
  homepage "https://github.com/mu-crew/mule"
  version "0.8.5"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/mu-crew/mule/releases/download/v0.8.5/mule-v0.8.5-aarch64-apple-darwin.tar.gz"
    sha256 "ec26928d97cced42fc92800adfe7eb0917bca67893ee0db2e558fc260824af00"
  end

  on_linux do
    on_intel do
      url "https://github.com/mu-crew/mule/releases/download/v0.8.5/mule-v0.8.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "df91516c36b239cdfa846da86878d14ed58dbb8b02037139156c4a50ea94c075"
    end

    on_arm do
      url "https://github.com/mu-crew/mule/releases/download/v0.8.5/mule-v0.8.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "00c7a3e506811c6da7b2582bc192e41708a5c1dc464f04bad4783cc4dd4a6908"
    end
  end

  def install
    bin.install "mule"
    bin.install "mu-plugin-mule"
    bin.install "mu3-plugin-mule"
    doc.install "README.md" if File.exist?("README.md")
    doc.install "CHANGELOG.md" if File.exist?("CHANGELOG.md")
    prefix.install "LICENSE" if File.exist?("LICENSE")
    prefix.install "licenses" if Dir.exist?("licenses")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mule --version")
  end
end
