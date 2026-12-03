class Azlogtail < Formula
  desc "Terminal log viewer for Azure Container Apps, Jobs, and App Service"
  homepage "https://github.com/nitaking/azlogtail"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.7.0/azlogtail_darwin_arm64.tar.gz"
      sha256 "43beca10b904ee9c6307dacaff06f34629e078cd81355d5ba2e73a22e19c7448"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.7.0/azlogtail_darwin_amd64.tar.gz"
      sha256 "fb131ffe3290f342e15018ab9fca23b608bce89581dc1bd999c5d90e6754f835"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.7.0/azlogtail_linux_arm64.tar.gz"
      sha256 "b3c2295a242e099034703a813deccca8fe449091a45b4cd567add0120f8c4ae1"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.7.0/azlogtail_linux_amd64.tar.gz"
      sha256 "387baec3aca915185600e46d8444431fd782b9d8bb233ec69994d3799290114e"
    end
  end

  def install
    bin.install "azlogtail"
  end

  test do
    assert_equal "azlogtail v0.7.0", shell_output("#{bin}/azlogtail --version").strip
  end
end
