class Debrief < Formula
  desc "Catch up with what the agents committed, and answer back"
  homepage "https://github.com/martintrojer/debrief"
  version "0.6.10"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/martintrojer/debrief/releases/download/v0.6.10/debrief-v0.6.10-aarch64-apple-darwin.tar.gz"
    sha256 "a6513850b6266376b5137461e94bcf83855d1e3a26fd32f89319965484a6f6aa"
  end

  on_linux do
    on_intel do
      url "https://github.com/martintrojer/debrief/releases/download/v0.6.10/debrief-v0.6.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06618de69a981fafd20651bf1514837a4cffef901e97814e6decfd21d435ac81"
    end

    on_arm do
      url "https://github.com/martintrojer/debrief/releases/download/v0.6.10/debrief-v0.6.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dcadfdf78993015a36b6457c881faca15dacf394500c78ca3139ccb482f8c9c7"
    end
  end

  def install
    bin.install "debrief"
    doc.install "README.md" if File.exist?("README.md")
    doc.install "CHANGELOG.md" if File.exist?("CHANGELOG.md")
    prefix.install "LICENSE" if File.exist?("LICENSE")
    prefix.install "licenses" if Dir.exist?("licenses")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/debrief --version")
  end
end
