class Acatail < Formula
  desc "Terminal log viewer for Azure Container Apps, Jobs, and App Service"
  homepage "https://github.com/nitaking/azlogtail"
  version "0.10.1"

  on_macos do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.10.1/acatail_darwin_arm64.tar.gz"
      sha256 "4a08e7524ac503999b5b15aedfe7095ab5079252ef963bb2d6dd8c124e5a6702"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.10.1/acatail_darwin_amd64.tar.gz"
      sha256 "a12acc7066bf3a36f5e0936e55ac17c4665aa3d4f3976be880065ebbd80033c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.10.1/acatail_linux_arm64.tar.gz"
      sha256 "648bcd3ea65ff9eddf1f9079492f8421fc3c8d430fbb3f7b883da2aa46136ac4"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.10.1/acatail_linux_amd64.tar.gz"
      sha256 "741b81b670e2644dcc8f6060d16b6adb95d0fee74a67b970f58682c54ed6e1fb"
    end
  end

  def install
    bin.install "acatail"

  end

  test do
    assert_equal "acatail v0.10.1", shell_output("#{bin}/acatail --version").strip

  end
end
