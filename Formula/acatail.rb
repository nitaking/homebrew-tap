class Acatail < Formula
  desc "Terminal log viewer for Azure Container Apps, Jobs, and App Service"
  homepage "https://github.com/nitaking/azlogtail"
  version "0.8.0"

  on_macos do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.8.0/acatail_darwin_arm64.tar.gz"
      sha256 "54793d9447fa4886866cd4db9eafcc3966fcc36bd08257f70a0f002fc1d8d7a9"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.8.0/acatail_darwin_amd64.tar.gz"
      sha256 "0773c694c6fcad8fec0f32e4a3b6479da8bc9f11cd784b0ed1e8a8957c177d59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.8.0/acatail_linux_arm64.tar.gz"
      sha256 "6b53811f00daf32c0a1c7e7cf004170b47f7cbbc02f0b1c83a38adadbf9698c1"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.8.0/acatail_linux_amd64.tar.gz"
      sha256 "7ad704054f0370aa8c1dc1132cd91fe9a16998554a27738af2b7d84009608e7c"
    end
  end

  def install
    bin.install "acatail"
  end

  test do
    assert_equal "acatail v0.8.0", shell_output("#{bin}/acatail --version").strip
  end
end
