class Vtmux < Formula
  desc "Drop-in tmux 3.8a replacement in Rust on Ghostty's libghostty-vt"
  homepage "https://github.com/martintrojer/vtmux"
  version "3.8a-2"
  license all_of: ["ISC", "MIT"]

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/martintrojer/vtmux/releases/download/v3.8a-2/vtmux-v3.8a-2-aarch64-apple-darwin.tar.gz"
    sha256 "312faca04e947b4d64f65a452e8f46a9b630f0c6f9d44dc2cc8fb38c09d13dea"
  end

  on_linux do
    on_intel do
      url "https://github.com/martintrojer/vtmux/releases/download/v3.8a-2/vtmux-v3.8a-2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "87874a11a0e9be977accbfba21373b8e713679783ab3153f3c40b3d12753e195"
    end

    on_arm do
      url "https://github.com/martintrojer/vtmux/releases/download/v3.8a-2/vtmux-v3.8a-2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fac887566ceb478896d8d90bc6c928da372763b384a1539811c5c16b0228cd91"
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
