class Vtmux < Formula
  desc "Drop-in tmux 3.8a replacement in Rust on Ghostty's libghostty-vt"
  homepage "https://github.com/martintrojer/vtmux"
  version "3.8a-1"
  license all_of: ["ISC", "MIT"]

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/martintrojer/vtmux/releases/download/v3.8a-1/vtmux-v3.8a-1-aarch64-apple-darwin.tar.gz"
    sha256 "7c33bdb2392f3056cda0a88cf0eae5f4086c2c3d5f1bed783ae23cc8e3e058ea"
  end

  on_linux do
    on_intel do
      url "https://github.com/martintrojer/vtmux/releases/download/v3.8a-1/vtmux-v3.8a-1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d42f69ce77ba14badc1ae935f7ffe25bd2c4db171e456644adcdee1a1afc92e5"
    end

    on_arm do
      url "https://github.com/martintrojer/vtmux/releases/download/v3.8a-1/vtmux-v3.8a-1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "55f7e40c55089603437eb39302c579082dbad9d3da2cff1d21eb865bf4f4a767"
    end
  end

  def install
    bin.install "vtmux"
    doc.install "README.md" if File.exist?("README.md")
    doc.install "CHANGELOG.md" if File.exist?("CHANGELOG.md")
    prefix.install "LICENSE" if File.exist?("LICENSE")
    prefix.install "licenses" if Dir.exist?("licenses")
  end

  def caveats
    <<~EOS
      vtmux installs as `vtmux` so it can sit alongside tmux.
      To use it as a drop-in `tmux` replacement, symlink it on your PATH:
        ln -sf "#{opt_bin}/vtmux" /usr/local/bin/tmux

      After `brew upgrade vtmux`, live-upgrade a running server with:
        vtmux vtmux-upgrade -b "#{opt_bin}/vtmux"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vtmux -V")
  end
end
