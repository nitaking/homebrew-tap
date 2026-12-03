class Acalog < Formula
  desc "Legacy Azure log viewer; install azlogtail for the current version"
  homepage "https://github.com/nitaking/azlogtail"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.2.0/acalog_darwin_arm64.tar.gz"
      sha256 "a0d8d7317ae97bdc9d8ee198259dc1f9b75d523a9544121e4a221f048d42123d"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.2.0/acalog_darwin_amd64.tar.gz"
      sha256 "1014b130158838bd457811f109308a98c707507d63a33f00db5b8609ad397322"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.2.0/acalog_linux_arm64.tar.gz"
      sha256 "494bb58bab7883728672d57b1ca238f69431caa35e9efddc4aa14fe01b274dcd"
    end
    on_intel do
      url "https://github.com/nitaking/azlogtail/releases/download/v0.2.0/acalog_linux_amd64.tar.gz"
      sha256 "64f47142b643f54c89d7c4aab2546745b0c4e744e31ddf1cbc2f6e9b002f98b7"
    end
  end

  def install
    bin.install "acalog"
  end

  def caveats
    <<~EOS
      acalog is the legacy command. To switch to azlogtail:

        malt tap --refresh nitaking/tap
        malt install nitaking/tap/azlogtail

      With Homebrew:

        brew install nitaking/tap/azlogtail
    EOS
  end

  test do
    assert_match "Usage: acalog", shell_output("#{bin}/acalog --help 2>&1")
  end
end
