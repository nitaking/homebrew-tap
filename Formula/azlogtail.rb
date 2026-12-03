class Azlogtail < Formula
  desc "Terminal log viewer for Azure Container Apps, Jobs, and App Service"
  homepage "https://github.com/nitaking/azlogtail"
  version "0.8.0"

  on_macos do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.8.0/azlogtail_darwin_arm64.tar.gz"
      sha256 "1f904a51ebabdb03f17f6b900df0ba2b065cefbadbdc010c7f641172f763b399"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.8.0/azlogtail_darwin_amd64.tar.gz"
      sha256 "226e8d7bf913311810c2b60e58464dba2cf98b88bfa3dc4e954e038634b6eb45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.8.0/azlogtail_linux_arm64.tar.gz"
      sha256 "1ae01d865748ea1d2b8557e8b517935675f775789b3639e14001f76cabc5dc5b"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.8.0/azlogtail_linux_amd64.tar.gz"
      sha256 "fa857ff5523ad80fd6f91a3e111aee22c2439a6977c8457866e4939473d19dd9"
    end
  end

  def install
    bin.install "azlogtail"
  end

  test do
    assert_equal "azlogtail v0.8.0", shell_output("#{bin}/azlogtail --version").strip
  end
end
