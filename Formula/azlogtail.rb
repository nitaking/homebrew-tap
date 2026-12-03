class Azlogtail < Formula
  desc "Terminal log viewer for Azure Container Apps, Jobs, and App Service"
  homepage "https://github.com/nitaking/azlogtail"
  version "0.9.0"

  on_macos do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.9.0/azlogtail_darwin_arm64.tar.gz"
      sha256 "4890010b821454b3cfa11c9da31e4c20d0fbd110f2fa7eb8b0a76de981918343"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.9.0/azlogtail_darwin_amd64.tar.gz"
      sha256 "a1db8c24d02f42283c148f9130a4b9fb4822c1d58814aa3be1646a558762c72e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.9.0/azlogtail_linux_arm64.tar.gz"
      sha256 "d9f9736bc12b70d6fd210b6466eddb212a566438fafcee0e319fc9edb4b6f565"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.9.0/azlogtail_linux_amd64.tar.gz"
      sha256 "47d737bd974cfafa38892ba98362cb02ccb3eac34ba22dbbceaf849c5c01a741"
    end
  end

  def install
    bin.install "azlogtail"
    bin.install_symlink "azlogtail" => "atail"
  end

  test do
    assert_equal "azlogtail v0.9.0", shell_output("#{bin}/azlogtail --version").strip
    assert_equal "azlogtail v0.9.0", shell_output("#{bin}/atail --version").strip
  end
end
