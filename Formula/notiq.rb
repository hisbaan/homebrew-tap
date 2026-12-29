class Notiq < Formula
  desc "Desktop companion for Android verification codes"
  homepage "https://github.com/hisbaan/notiq"
  url "https://github.com/hisbaan/notiq/releases/download/canary/notiq-canary-15.1-c1d45d3-aarch64-darwin.tar.gz"
  version "0.0.15.1"
  sha256 "5f58dc1dbcb080a3c47c5ed9baea32842334204529ce71172f2d1eeb6dcb607e"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "qrencode"

  def install
    libexec.install "Notiq.app"
    bin.write_exec_script libexec/"Notiq.app/Contents/MacOS/notiq"
  end

  def caveats
    <<~EOS
      Run notiq pair, then brew services start notiq without sudo.
      Enable Notiq in System Settings > Privacy & Security > Accessibility.
      To reveal the app in Finder, run open -R "#{opt_libexec}/Notiq.app"
    EOS
  end

  service do
    run [opt_libexec/"Notiq.app/Contents/MacOS/notiq", "daemon"]
    environment_variables PATH: std_service_path_env
    keep_alive successful_exit: false
  end
end
