class Acatail < Formula
  desc "Terminal log viewer for Azure Container Apps and Jobs"
  homepage "https://github.com/nitaking/acatail"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/nitaking/acatail/releases/download/v0.3.0/acatail_darwin_arm64.tar.gz"
      sha256 "79be063f8c3403ffbf64dc56e8e27fbd63eb058b529cc9323d2002b810b55dc8"
    end
    on_intel do
      url "https://github.com/nitaking/acatail/releases/download/v0.3.0/acatail_darwin_amd64.tar.gz"
      sha256 "3db50a219df2d911d75b958359a16b03e865b8d31446fac0e998523ded278fb7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitaking/acatail/releases/download/v0.3.0/acatail_linux_arm64.tar.gz"
      sha256 "b773d3cba3dd88de0e03862154c048ceca188f910ce8d307a943c87b989dde48"
    end
    on_intel do
      url "https://github.com/nitaking/acatail/releases/download/v0.3.0/acatail_linux_amd64.tar.gz"
      sha256 "a41e05ba31fd356e3c991590dd6133edf7fe071e9fcac07a34c2e41b9efcefc4"
    end
  end

  def install
    bin.install "acatail"
  end

  test do
    assert_match "Usage: acatail", shell_output("#{bin}/acatail --help 2>&1")
  end
end
