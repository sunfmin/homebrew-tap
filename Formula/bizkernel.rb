class Bizkernel < Formula
  desc "Records a business's facts on one server, with workers on your own machine"
  homepage "https://github.com/sunfmin/bizkernel-releases"
  version "0.6.40"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.40/bizkernel-0.6.40-macos-arm64.tar.gz"
    sha256 "28a89c72a7b946ed128fcd52d85ac531cdaae520211ebbc7da3455c1fe1eb8f3"
  end
  on_intel do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.40/bizkernel-0.6.40-macos-x86_64.tar.gz"
    sha256 "0ee979fdfd2e8697405a286efdca512ee0d88eeca169cf5960b71f4748c73c1d"
  end

  def install
    bin.install "bk", "bk-server", "file-intake", "im-transcribe", "report-render", "voice-transcode", "wechat-intake"
  end

  def caveats
    <<~EOS
      Modules and hosted workers are not installed here: each is released
      by its own version, and bk installs it into a kernel by name
      (bk catalog lists them).
      The workers that run on this machine (file-intake, im-transcribe, report-render, voice-transcode, wechat-intake) each need
      what `bk catalog <name>` lists under "machine", which Homebrew
      does not install.
    EOS
  end

  test do
    assert_equal "bk 0.6.40", shell_output("#{bin}/bk --version").strip
    assert_equal "bk-server 0.6.40", shell_output("#{bin}/bk-server --version").strip
    assert_equal "file-intake 0.6.40", shell_output("#{bin}/file-intake --version").strip
    assert_equal "im-transcribe 0.6.40", shell_output("#{bin}/im-transcribe --version").strip
    assert_equal "report-render 0.2.4", shell_output("#{bin}/report-render --version").strip
    assert_equal "voice-transcode 0.2.4", shell_output("#{bin}/voice-transcode --version").strip
    assert_equal "wechat-intake 0.6.40", shell_output("#{bin}/wechat-intake --version").strip
  end
end
