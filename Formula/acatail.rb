class Acatail < Formula
  desc "Terminal log viewer for Azure Container Apps and Jobs"
  homepage "https://github.com/nitaking/acatail"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/nitaking/acatail/releases/download/v0.4.0/acatail_darwin_arm64.tar.gz"
      sha256 "d520e6e1c58597aa9dae28f71c7809aec7f150c47f7341cd0c678e9bbc6668ab"
    end
    on_intel do
      url "https://github.com/nitaking/acatail/releases/download/v0.4.0/acatail_darwin_amd64.tar.gz"
      sha256 "0569992e299360679f67822e74e9e2aa46b6def0c943762351e8f797a2efcb25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitaking/acatail/releases/download/v0.4.0/acatail_linux_arm64.tar.gz"
      sha256 "f4e84f58a8c78bf71d0d8ac6a8e9d0622d7ad247df9d4a0cc4c3ce30df54ca20"
    end
    on_intel do
      url "https://github.com/nitaking/acatail/releases/download/v0.4.0/acatail_linux_amd64.tar.gz"
      sha256 "c46e76e199b27a6d2b9a5e5c23fa39c7850b501a0d9a84b4dde5b6199b65938e"
    end
  end

  def install
    bin.install "acatail"
  end

  test do
    assert_match "Usage: acatail", shell_output("#{bin}/acatail --help 2>&1")
  end
end
