class Azlogtail < Formula
  desc "Terminal log viewer for Azure Container Apps, Jobs, and App Service"
  homepage "https://github.com/nitaking/azlogtail"
  version "0.10.1"

  on_macos do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.10.1/azlogtail_darwin_arm64.tar.gz"
      sha256 "276bbd394364c0bd1c70bab72ef61fdd29118d14a1c112cf3787dd27ff01d5d1"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.10.1/azlogtail_darwin_amd64.tar.gz"
      sha256 "f902d0e4e39413da5fee64a1b83481e82ed1432e38872c883265f864c1110265"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.10.1/azlogtail_linux_arm64.tar.gz"
      sha256 "eadb18ef3af43eafff6ef7b50a43b5d322096c591c8896ed64c978a4d5e4a959"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.10.1/azlogtail_linux_amd64.tar.gz"
      sha256 "b32e8baef56c0924e0d00195da5633266caf47ef14589b9f5c3e3e8a7a4a16aa"
    end
  end

  def install
    bin.install "azlogtail"
    bin.install_symlink "azlogtail" => "atail"
  end

  test do
    assert_equal "azlogtail v0.10.1", shell_output("#{bin}/azlogtail --version").strip
    assert_equal "azlogtail v0.10.1", shell_output("#{bin}/atail --version").strip
  end
end
