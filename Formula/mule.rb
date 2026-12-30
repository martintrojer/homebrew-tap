class Mule < Formula
  desc "Durable remote SSH jobs, files and agent tools"
  homepage "https://github.com/mu-crew/mule"
  version "0.8.4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/mu-crew/mule/releases/download/v0.8.4/mule-v0.8.4-aarch64-apple-darwin.tar.gz"
    sha256 "1045440db5de1dd69344d109eb183a54e62a3725e6ae07c3305dc5ea6f273fa5"
  end

  on_linux do
    on_intel do
      url "https://github.com/mu-crew/mule/releases/download/v0.8.4/mule-v0.8.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fea59fc5b59a17672085ed125ed68ac19739e793f06dd4ef3d6c0973aa4243e6"
    end

    on_arm do
      url "https://github.com/mu-crew/mule/releases/download/v0.8.4/mule-v0.8.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0cecbd7b7bdaebe31e49b444c788051ee9bd3375aacb28e408a20b6aea58957"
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
