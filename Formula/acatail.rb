class Acatail < Formula
  desc "Terminal log viewer for Azure Container Apps, Jobs, and App Service"
  homepage "https://github.com/nitaking/azlogtail"
  version "0.9.0"

  on_macos do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.9.0/acatail_darwin_arm64.tar.gz"
      sha256 "acc4efdf646637d243613077f37afa2f9d1aaa022fbda9749107067f7f3212c5"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.9.0/acatail_darwin_amd64.tar.gz"
      sha256 "9b41077f9cec30a1b1ac9355b85ab84518aaf46c488217dcd24a89bcf26b9218"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.9.0/acatail_linux_arm64.tar.gz"
      sha256 "f0d44f27f6f5e6ef086139af048a1bbb8377133f23d2abef0480061d199a0ad2"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.9.0/acatail_linux_amd64.tar.gz"
      sha256 "1a179d7110c1d7dbd6b4bcefac8516ed4799fe625501482a347067b18ac9ec23"
    end
  end

  def install
    bin.install "acatail"

  end

  test do
    assert_equal "acatail v0.9.0", shell_output("#{bin}/acatail --version").strip

  end
end
