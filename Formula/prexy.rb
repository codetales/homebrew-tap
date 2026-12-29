# Generated from packaging/homebrew/prexy.rb in codetales/prexy. Do not edit.
class Prexy < Formula
  desc "Authorization proxy between the Rex client and untrusted Rex servers"
  homepage "https://github.com/codetales/prexy"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/codetales/prexy/releases/download/v0.1.0/prexy_0.1.0_darwin_arm64.tar.gz"
      sha256 "d085dd04febc626d6e0e07aa083812a359fda7611b2c29ba588ddb523e8a6426"
    end
    on_intel do
      url "https://github.com/codetales/prexy/releases/download/v0.1.0/prexy_0.1.0_darwin_amd64.tar.gz"
      sha256 "a2003ae83f755a14fae498508d5a1fa2488df7a6e57f950020b8077b6b074108"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/codetales/prexy/releases/download/v0.1.0/prexy_0.1.0_linux_arm64.tar.gz"
      sha256 "7b8be3b06dcc53a9851701b05047161fc0cd0c121cbbf30f0a4b1749cb0c3728"
    end
    on_intel do
      url "https://github.com/codetales/prexy/releases/download/v0.1.0/prexy_0.1.0_linux_amd64.tar.gz"
      sha256 "07275fcbdbcdcb1b75ee4d9c5f9dc052d288e18b096d8ec898b6946811073a5a"
    end
  end

  def install
    bin.install "prexy"
  end

  def caveats
    on_macos do
      <<~EOS
        Prexy does not start by itself. Write ~/.config/prexy/config.toml, then
        install and start its LaunchAgent:
          prexy setup

        After `brew upgrade prexy`, restart it to run the new version:
          prexy start

        Before `brew uninstall prexy`, stop it and remove the LaunchAgent:
          prexy stop
          rm ~/Library/LaunchAgents/local.prexy.plist
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prexy version")
  end
end
