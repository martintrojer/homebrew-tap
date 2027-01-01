class Mu3 < Formula
  desc "Durable crew-coordination state machine for T3 Code"
  homepage "https://github.com/mu-crew/mu3"
  version "0.2.8"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/mu-crew/mu3/releases/download/v0.2.8/mu3-v0.2.8-aarch64-apple-darwin.tar.gz"
    sha256 "63ced02d948e58174b7df1c2a50b52159fc4f4e73ff6f88c0b61ac74229bdafe"
  end

  on_linux do
    on_intel do
      url "https://github.com/mu-crew/mu3/releases/download/v0.2.8/mu3-v0.2.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3003658e34331a054768c31dca6705860aa0621ffbc29454cb4046953eac38b3"
    end

    on_arm do
      url "https://github.com/mu-crew/mu3/releases/download/v0.2.8/mu3-v0.2.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "afd66fc21b37ef9fef4cad4052393c8365904db4d04d4b45e26d0180f328b77a"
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
