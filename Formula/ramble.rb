class Ramble < Formula
  desc "Read-only TUI markdown reader with a built-in notebook index"
  homepage "https://github.com/martintrojer/ramble"
  version "0.5.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/martintrojer/ramble/releases/download/v0.5.0/ramble-v0.5.0-aarch64-apple-darwin.tar.gz"
    sha256 "f39b22e041bf0e86916b948ec03fe458a7a50cdd5f2184c04c62d25ee4ce209c"
  end

  on_linux do
    on_intel do
      url "https://github.com/martintrojer/ramble/releases/download/v0.5.0/ramble-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "86f76d8b335475fcc05da35abeca7197809873a0ae611c004498538ab93407c1"
    end

    on_arm do
      url "https://github.com/martintrojer/ramble/releases/download/v0.5.0/ramble-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d2e5c4daffce469aaaa89e2c50e64b09dd56ceff8375cfdc88f1c0e734e48e8d"
    end
  end

  def install
    bin.install "ramble"
    doc.install "README.md" if File.exist?("README.md")
    doc.install "CHANGELOG.md" if File.exist?("CHANGELOG.md")
    prefix.install "LICENSE" if File.exist?("LICENSE")
    prefix.install "licenses" if Dir.exist?("licenses")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ramble --version")
  end
end
