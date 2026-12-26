cask "notiq@canary" do
  version "6.1"
  sha256 "cff4a72c8ab37b23b036c97d50528020c9459a093e69264b939a3e925688d914"

  url "https://github.com/hisbaan/notiq/releases/download/canary/notiq-canary-6.1-6f1de7c-aarch64-darwin.tar.gz"
  name "Notiq"
  desc "Desktop companion for Android verification codes"
  homepage "https://github.com/hisbaan/notiq"

  conflicts_with cask: "notiq"
  depends_on arch: :arm64
  depends_on formula: "qrencode"

  app "Notiq.app"
  binary "#{appdir}/Notiq.app/Contents/MacOS/notiq"
end
