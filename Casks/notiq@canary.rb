cask "notiq@canary" do
  version "8.1"
  sha256 "ca294280e6c8b2627948076ccd88f37b3de489cfe76a931d7fb843dc242db370"

  url "https://github.com/hisbaan/notiq/releases/download/canary/notiq-canary-8.1-a423446-aarch64-darwin.tar.gz"
  name "Notiq"
  desc "Desktop companion for Android verification codes"
  homepage "https://github.com/hisbaan/notiq"

  conflicts_with cask: "notiq"
  depends_on arch: :arm64
  depends_on formula: "qrencode"

  app "Notiq.app"
  binary "#{appdir}/Notiq.app/Contents/MacOS/notiq"
end
