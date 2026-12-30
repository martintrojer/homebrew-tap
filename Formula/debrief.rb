class Debrief < Formula
  desc "Catch up with what the agents committed, and answer back"
  homepage "https://github.com/martintrojer/debrief"
  version "0.6.11"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/martintrojer/debrief/releases/download/v0.6.11/debrief-v0.6.11-aarch64-apple-darwin.tar.gz"
    sha256 "b874fd03561987e6804a8b5b41f9013876f5e1810be18a60561ab8935eb83348"
  end

  on_linux do
    on_intel do
      url "https://github.com/martintrojer/debrief/releases/download/v0.6.11/debrief-v0.6.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e87efeb8095016c63f6124cb8e66db241f038f8fc62f84d470359c3e34d4b7f9"
    end

    on_arm do
      url "https://github.com/martintrojer/debrief/releases/download/v0.6.11/debrief-v0.6.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e32a64b14d79593949634eccff4c7d0990bd6d420c7d2926539a6039b4f4bbb2"
    end
  end

  def install
    bin.install "debrief"
    doc.install "README.md" if File.exist?("README.md")
    doc.install "CHANGELOG.md" if File.exist?("CHANGELOG.md")
    prefix.install "LICENSE" if File.exist?("LICENSE")
    prefix.install "licenses" if Dir.exist?("licenses")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/debrief --version")
  end
end
