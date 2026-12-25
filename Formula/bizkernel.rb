class Bizkernel < Formula
  desc "Records a business's facts on one server, with workers on your own machine"
  homepage "https://github.com/sunfmin/bizkernel-releases"
  version "0.6.57"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.57/bizkernel-0.6.57-macos-arm64.tar.gz"
    sha256 "97dd3b99812931905382aac6d5c8d39307c1319c65ef938f69b9b84d2719045f"
  end
  on_intel do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.57/bizkernel-0.6.57-macos-x86_64.tar.gz"
    sha256 "1eb081d6557b39985ea0894a0b1e53a2385c3c1fe862cd8d9c241e26e8553934"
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
    assert_equal "bk 0.6.57", shell_output("#{bin}/bk --version").strip
    assert_equal "bk-server 0.6.57", shell_output("#{bin}/bk-server --version").strip
    assert_equal "file-intake 0.6.57", shell_output("#{bin}/file-intake --version").strip
    assert_equal "im-transcribe 0.6.57", shell_output("#{bin}/im-transcribe --version").strip
    assert_equal "report-render 0.2.5", shell_output("#{bin}/report-render --version").strip
    assert_equal "voice-transcode 0.2.7", shell_output("#{bin}/voice-transcode --version").strip
    assert_equal "wechat-intake 0.6.57", shell_output("#{bin}/wechat-intake --version").strip
  end
end
