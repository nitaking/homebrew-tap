class Acatail < Formula
  desc "Terminal log viewer for Azure Container Apps, Jobs, and App Service"
  homepage "https://github.com/nitaking/azlogtail"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.7.0/acatail_darwin_arm64.tar.gz"
      sha256 "c8e91efcf7533c612fe41f2aad7dc301395a564df205f4a82b8112d438c83a27"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.7.0/acatail_darwin_amd64.tar.gz"
      sha256 "829367f59f5b54f0fed6802483c05bb355ff45ad184426918ef50426f499fdbe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.7.0/acatail_linux_arm64.tar.gz"
      sha256 "9f99bbc956677de55fdc9ccb9af831ac323e3b75be947285d25bdabcc461c6de"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.7.0/acatail_linux_amd64.tar.gz"
      sha256 "485398fc3f6b53db09190d3173cba5977de7c8cb7ce14ee1ab5b0941f257b291"
    end
  end

  def install
    bin.install "acatail"
  end

  test do
    assert_equal "acatail v0.7.0", shell_output("#{bin}/acatail --version").strip
  end
end
