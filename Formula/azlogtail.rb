class Azlogtail < Formula
  desc "Terminal log viewer for Azure Container Apps, Jobs, and App Service"
  homepage "https://github.com/nitaking/azlogtail"
  version "0.10.0"

  on_macos do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.10.0/azlogtail_darwin_arm64.tar.gz"
      sha256 "43c556062773c66a4efd0ec8dee8a41ae1e8877e13a4eb965592341e55a4275c"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.10.0/azlogtail_darwin_amd64.tar.gz"
      sha256 "27db41f9caa63a9eba157948b4625faf9a4e027b14a3032cf854ff982a23adf4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.10.0/azlogtail_linux_arm64.tar.gz"
      sha256 "b5962be5467e5dccea7d27b25843b75dff0bbad73c3d1c3bbd3cf5b0a7f5ceee"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.10.0/azlogtail_linux_amd64.tar.gz"
      sha256 "b949e1c838364969fff95cbd7a02ded2053a1617ee63cfc78fbec1877ffebacf"
    end
  end

  def install
    bin.install "azlogtail"
    bin.install_symlink "azlogtail" => "atail"
  end

  test do
    assert_equal "azlogtail v0.10.0", shell_output("#{bin}/azlogtail --version").strip
    assert_equal "azlogtail v0.10.0", shell_output("#{bin}/atail --version").strip
  end
end
