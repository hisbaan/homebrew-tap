class Notiq < Formula
  desc "Desktop companion for Android verification codes"
  homepage "https://github.com/hisbaan/notiq"
  url "https://github.com/hisbaan/notiq/releases/download/canary/notiq-canary-16.1-3a3a24c-aarch64-darwin.tar.gz"
  version "0.0.16.1"
  sha256 "af862c35009db1a34c879ecfabaa5e05f301021b65bd2c77a0a5911404d6ada1"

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
