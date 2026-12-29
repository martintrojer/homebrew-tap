class Mu3 < Formula
  desc "Durable crew-coordination state machine for T3 Code"
  homepage "https://github.com/mu-crew/mu3"
  version "0.2.5"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/mu-crew/mu3/releases/download/v0.2.5/mu3-v0.2.5-aarch64-apple-darwin.tar.gz"
    sha256 "70bd9c3041cd602d744d990e87b0a79fa37aba43ed5d572b2469b7c58f09b359"
  end

  on_linux do
    on_intel do
      url "https://github.com/mu-crew/mu3/releases/download/v0.2.5/mu3-v0.2.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f16fdf59ccce2aeba8de42804ecf77bec099aa9a9ef67e92c627bd755d3c5a15"
    end

    on_arm do
      url "https://github.com/mu-crew/mu3/releases/download/v0.2.5/mu3-v0.2.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "08fb4c87becd716a0735dcd7a99d7528b799c2c38e6e1c175b38930eedf3e884"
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
