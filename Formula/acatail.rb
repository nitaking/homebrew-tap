class Acatail < Formula
  desc "Terminal log viewer for Azure Container Apps and Jobs"
  homepage "https://github.com/nitaking/acatail"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/nitaking/acatail/releases/download/v0.5.0/acatail_darwin_arm64.tar.gz"
      sha256 "c005dcaf942dd52c4be95cee499f8ac9ac7ec0d165945b136b5d4df1eb08f0c4"
    end
    on_intel do
      url "https://github.com/nitaking/acatail/releases/download/v0.5.0/acatail_darwin_amd64.tar.gz"
      sha256 "c73c9fc0bc8fe7454bfba5092cfc364ef2c4bb66123f672c8d6db7d475680658"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitaking/acatail/releases/download/v0.5.0/acatail_linux_arm64.tar.gz"
      sha256 "55b94d84e5e02f109f49f53a5088392e90d2cc22c73e3a6da5886d41a7e58064"
    end
    on_intel do
      url "https://github.com/nitaking/acatail/releases/download/v0.5.0/acatail_linux_amd64.tar.gz"
      sha256 "1002268d65f7c12342420f865d5c5e695510f0e837d14ed8216a2c0b93ab3ce3"
    end
  end

  def install
    bin.install "acatail"
  end

  test do
    assert_match "Usage: acatail", shell_output("#{bin}/acatail --help 2>&1")
  end
end
