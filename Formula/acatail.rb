class Acatail < Formula
  desc "Terminal log viewer for Azure Container Apps, Jobs, and App Service"
  homepage "https://github.com/nitaking/azlogtail"
  version "0.10.0"

  on_macos do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.10.0/acatail_darwin_arm64.tar.gz"
      sha256 "9a600b80b79b2aad9ed7d17d1498dfbbc04f1224914848ccb78a52f37f4df426"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.10.0/acatail_darwin_amd64.tar.gz"
      sha256 "a9ccae5a7d7cf7c7900e0365a59346c8f65ef74a6b0183ff5e625d392b8a9fe9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.10.0/acatail_linux_arm64.tar.gz"
      sha256 "df3f70119358d748c5b687cc52ad2c6f7cbe3cdf08a28a435924e0ef7012a29b"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.10.0/acatail_linux_amd64.tar.gz"
      sha256 "371971b814b1d78aa7f68e560485eae7a3b18e67c40e4346e094eb83a07afc2a"
    end
  end

  def install
    bin.install "acatail"

  end

  test do
    assert_equal "acatail v0.10.0", shell_output("#{bin}/acatail --version").strip

  end
end
