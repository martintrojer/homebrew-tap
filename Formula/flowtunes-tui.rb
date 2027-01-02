class FlowtunesTui < Formula
  desc "Endless local AI music player in your terminal for ACE-Step"
  homepage "https://github.com/martintrojer/flowtunes-tui"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/martintrojer/flowtunes-tui/releases/download/v0.1.0/flowtunes-tui-v0.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "e94e414271af67d6a0fe161030218933e0da1b1d796ea1ff8024aa2f42821dc3"
  end

  on_linux do
    on_intel do
      url "https://github.com/martintrojer/flowtunes-tui/releases/download/v0.1.0/flowtunes-tui-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b5f78270cd23fe52538bfb4fcbd9a039098eab8e1d198388a468b82c9f992fc"
    end

    on_arm do
      url "https://github.com/martintrojer/flowtunes-tui/releases/download/v0.1.0/flowtunes-tui-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c620f30fc3c328d1e3c57d4da5efc3d7c8eb46b2eabe789f3608fafaa5c7c362"
    end
  end

  def install
    bin.install "flowtunes-tui"
    doc.install "README.md" if File.exist?("README.md")
    doc.install "CHANGELOG.md" if File.exist?("CHANGELOG.md")
    prefix.install "LICENSE" if File.exist?("LICENSE")
    prefix.install "licenses" if Dir.exist?("licenses")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/flowtunes-tui --version")
  end
end
