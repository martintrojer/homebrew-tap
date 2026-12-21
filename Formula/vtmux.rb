class Vtmux < Formula
  desc "Drop-in tmux 3.8a replacement in Rust on Ghostty's libghostty-vt"
  homepage "https://github.com/martintrojer/vtmux"
  version "3.8a"
  license all_of: ["ISC", "MIT"]

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/martintrojer/vtmux/releases/download/v3.8a/vtmux-v3.8a-aarch64-apple-darwin.tar.gz"
    sha256 "e88235923aee05f75b95c0dd43d5b364bc643bb79bfc1ebe0e9d4261954ea1e2"
  end

  on_linux do
    on_intel do
      url "https://github.com/martintrojer/vtmux/releases/download/v3.8a/vtmux-v3.8a-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f7c8f901295c11c121b1a5147b278aa66ddc6625c04e997b225113a8a710fe78"
    end

    on_arm do
      url "https://github.com/martintrojer/vtmux/releases/download/v3.8a/vtmux-v3.8a-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6052b435220a998b407140fdd15038f8745a17ea941c7957aaf3554353e10323"
    end
  end

  def install
    bin.install "vtmux"
    doc.install "README.md", "CHANGELOG.md"
    prefix.install "LICENSE", "licenses"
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
    assert_equal "vtmux #{version}", shell_output("#{bin}/vtmux -V").strip
  end
end
