cask "earq" do
  arch arm: "arm64"

  version "0.3.4"
  sha256 "f470f204e848324b5764444e884f1c6d08f90427a2852db001cca72cd767bc1d"

  url "https://github.com/martintrojer/earq/releases/download/v#{version}/earq-#{version}-macos-#{arch}.dmg"
  name "earq"
  desc "Headphone EQ that learns your ears, and how you hear"
  homepage "https://github.com/martintrojer/earq"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "earqd.app"
  binary "#{appdir}/earqd.app/Contents/MacOS/earq"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/earqd.app"],
                   sudo: false
  end

  caveats <<~EOS
    Launch earqd.app from Applications, and optionally install the agent skill:
      earq skill install
  EOS
end
