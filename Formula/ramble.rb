class Ramble < Formula
  desc "Read-only TUI markdown reader with a built-in notebook index"
  homepage "https://github.com/martintrojer/ramble"
  version "0.5.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/martintrojer/ramble/releases/download/v0.5.1/ramble-v0.5.1-aarch64-apple-darwin.tar.gz"
    sha256 "0219365a58af09b7bc19713a545b067773f236be1e81948755c98e789e7f4461"
  end

  on_linux do
    on_intel do
      url "https://github.com/martintrojer/ramble/releases/download/v0.5.1/ramble-v0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62e5e7acec9293fba87db42a368e66fba5fbee10d36ccbe2901bf28b327cdd04"
    end

    on_arm do
      url "https://github.com/martintrojer/ramble/releases/download/v0.5.1/ramble-v0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a4ac3083b67def208f7baa747ea97d20b174edd911a9795299c33e29552a6f5"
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
