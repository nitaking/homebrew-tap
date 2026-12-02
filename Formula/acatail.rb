class Acatail < Formula
  desc "Terminal log viewer for Azure Container Apps and Jobs"
  homepage "https://github.com/nitaking/acatail"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/nitaking/acatail/releases/download/v0.6.0/acatail_darwin_arm64.tar.gz"
      sha256 "5accd56339efced00e0f506fb91f0b118f31ebbcd0f5ed4e03b8f44511d69696"
    end
    on_intel do
      url "https://github.com/nitaking/acatail/releases/download/v0.6.0/acatail_darwin_amd64.tar.gz"
      sha256 "206003909fd92340b4d093934ad5f7c5248f850d6a90180d6ba530e3b41a46fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitaking/acatail/releases/download/v0.6.0/acatail_linux_arm64.tar.gz"
      sha256 "6976d8973cd94a1f3fd400108ce28a409f76f757b6be568c93c0fef0c06a5767"
    end
    on_intel do
      url "https://github.com/nitaking/acatail/releases/download/v0.6.0/acatail_linux_amd64.tar.gz"
      sha256 "c122e4e84950572e4353a11ba2af06c38411e5a0b2ebdc4766eef44cffde1b14"
    end
  end

  def install
    bin.install "acatail"
  end

  test do
    assert_match "Usage: acatail", shell_output("#{bin}/acatail --help 2>&1")
  end
end
