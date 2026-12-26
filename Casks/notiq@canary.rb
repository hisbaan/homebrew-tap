cask "notiq@canary" do
  version "7.1"
  sha256 "64c79ddc903e97b39f9f6f3a37b02f1dcb86de19ce2efa375ffcdee18cb2a74c"

  url "https://github.com/hisbaan/notiq/releases/download/canary/notiq-canary-7.1-400ca59-aarch64-darwin.tar.gz"
  name "Notiq"
  desc "Desktop companion for Android verification codes"
  homepage "https://github.com/hisbaan/notiq"

  conflicts_with cask: "notiq"
  depends_on arch: :arm64
  depends_on formula: "qrencode"

  app "Notiq.app"
  binary "#{appdir}/Notiq.app/Contents/MacOS/notiq"
end
