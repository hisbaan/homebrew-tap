cask "notiq@canary" do
  version "5.2"
  sha256 "f8d837c57131ed5deaba57acdd0672b763a47e5d78c4bf85364719ccf25e3a79"

  url "https://github.com/hisbaan/notiq/releases/download/canary/notiq-5.2-8f77a5b-aarch64-darwin.tar.gz"
  name "Notiq"
  desc "Desktop companion for Android verification codes"
  homepage "https://github.com/hisbaan/notiq"

  conflicts_with cask: "notiq"
  depends_on arch: :arm64
  depends_on formula: "qrencode"

  app "Notiq.app"
  binary "#{appdir}/Notiq.app/Contents/MacOS/notiq"
end
