class Mu3 < Formula
  desc "Durable crew-coordination state machine for T3 Code"
  homepage "https://github.com/mu-crew/mu3"
  version "0.2.7"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/mu-crew/mu3/releases/download/v0.2.7/mu3-v0.2.7-aarch64-apple-darwin.tar.gz"
    sha256 "3b818722b7a211a7925c033756253a03c1dbd5433b34697e129e0efaae8abda0"
  end

  on_linux do
    on_intel do
      url "https://github.com/mu-crew/mu3/releases/download/v0.2.7/mu3-v0.2.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bb98c358612c4ce43af21e198d51f58334a5bb31ad83d9ea09a89ee0ea516753"
    end

    on_arm do
      url "https://github.com/mu-crew/mu3/releases/download/v0.2.7/mu3-v0.2.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "670899e88734a4fd4470ef4396a525932ac41f3853dd03c8f492dccecf1ebc58"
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
