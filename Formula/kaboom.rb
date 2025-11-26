class Kaboom < Formula
    desc "A CLI typing game inspired by BombParty"
    homepage "https://github.com/hisbaan/kaboom"
    url "https://github.com/hisbaan/kaboom/releases/download/v0.0.1/kaboom-0.0.1-x86_64-apple-darwin.tar.gz"
    sha256 "ce47bbd160a90aaaa982041bb7061e23e16c991a72337ddb11a25e47de43f0f0"
    version "0.0.1"

    def install
        bin.install "kaboom"
    end
end
