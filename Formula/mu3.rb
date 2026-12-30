class Mu3 < Formula
  desc "Durable crew-coordination state machine for T3 Code"
  homepage "https://github.com/mu-crew/mu3"
  version "0.2.6"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/mu-crew/mu3/releases/download/v0.2.6/mu3-v0.2.6-aarch64-apple-darwin.tar.gz"
    sha256 "f799b2cc45babbaeb8cb127e42f910148ed50113e3d8f34a9682fc42b5299fff"
  end

  on_linux do
    on_intel do
      url "https://github.com/mu-crew/mu3/releases/download/v0.2.6/mu3-v0.2.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf069b2b1cdc19d586cf0006b73abb613281c9a8443e8c52ed64a54457781802"
    end

    on_arm do
      url "https://github.com/mu-crew/mu3/releases/download/v0.2.6/mu3-v0.2.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4ca321a0604d022373525bc0e4e16ae71213414a679fa19f4cfc5f89bbbb96b6"
    end
  end

  def install
    bin.install "mu3"
    doc.install "README.md" if File.exist?("README.md")
    doc.install "CHANGELOG.md" if File.exist?("CHANGELOG.md")
    prefix.install "LICENSE" if File.exist?("LICENSE")
    prefix.install "licenses" if Dir.exist?("licenses")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mu3 --version")
  end
end
