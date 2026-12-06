class Bizkernel < Formula
  desc "Business kernel: bk, bk-server and the workers that run on your machine"
  homepage "https://github.com/sunfmin/bizkernel-releases"
  version "0.6.6"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.6/bizkernel-0.6.6-macos-arm64.tar.gz"
    sha256 "eafa8c635366fbdf70a3b6acbaae710685e634c6095c7f141588a1d40e168c8a"
  end
  on_intel do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.6/bizkernel-0.6.6-macos-x86_64.tar.gz"
    sha256 "65270a4f88750f7f491a784503cbcae90c94c15701be59681383684efb4c18ad"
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
    assert_equal "bk 0.6.6", shell_output("#{bin}/bk --version").strip
    assert_equal "bk-server 0.6.6", shell_output("#{bin}/bk-server --version").strip
    assert_equal "file-intake 0.6.6", shell_output("#{bin}/file-intake --version").strip
    assert_equal "im-transcribe 0.6.6", shell_output("#{bin}/im-transcribe --version").strip
    assert_equal "report-render 0.2.3", shell_output("#{bin}/report-render --version").strip
    assert_equal "voice-transcode 0.2.3", shell_output("#{bin}/voice-transcode --version").strip
    assert_equal "wechat-intake 0.6.6", shell_output("#{bin}/wechat-intake --version").strip
  end
end
