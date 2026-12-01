class Acatail < Formula
  desc "Terminal log viewer for Azure Container Apps and Jobs"
  homepage "https://github.com/nitaking/acatail"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/nitaking/acatail/releases/download/v0.3.1/acatail_darwin_arm64.tar.gz"
      sha256 "549b0f7efbef4c7e389be3fc45907b8d7c1c4c7ebad811da1ec2b829278cecf0"
    end
    on_intel do
      url "https://github.com/nitaking/acatail/releases/download/v0.3.1/acatail_darwin_amd64.tar.gz"
      sha256 "51baaf80d9d1408876fd60b318dda282d4aa9de38fbb23655d4cc8dd95db1b25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitaking/acatail/releases/download/v0.3.1/acatail_linux_arm64.tar.gz"
      sha256 "5d8e4b05391eacb8b824fe9d4e873c759d671a26df6b967d07e447cecb22e5a3"
    end
    on_intel do
      url "https://github.com/nitaking/acatail/releases/download/v0.3.1/acatail_linux_amd64.tar.gz"
      sha256 "efc102fcf1d4e748bb661e6f63466221a42a05a37893a0f0503d4bba7c31efc8"
    end
  end

  def install
    bin.install "acatail"
  end

  test do
    assert_match "Usage: acatail", shell_output("#{bin}/acatail --help 2>&1")
  end
end
