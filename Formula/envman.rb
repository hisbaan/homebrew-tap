class Envman < Formula
  desc "A CLI .env file manager"
  homepage "https://github.com/hisbaan/envman"
  url "https://github.com/hisbaan/envman/releases/download/v0.0.1/envman-darwin-arm64.tar.gz"
  sha256 "3893ea87b666d6b6a24b0296ed5a2fb15f55c36b47325b6bf5fed5ba8dce64e9"
  version "0.0.1"

  def install
    bin.install "envman"
    bash_completion.install "envman.bash"
    fish_completion.install "envman.fish"
    zsh_completion.install "_envman"
  end
end
