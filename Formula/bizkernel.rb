class Bizkernel < Formula
  desc "Records a business's facts on one server, with workers on your own machine"
  homepage "https://github.com/sunfmin/bizkernel-releases"
  version "0.6.56"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.56/bizkernel-0.6.56-macos-arm64.tar.gz"
    sha256 "90428fe64412459d0b5bf879f2b4af969e8743dc887692e8985b9e25d94daa19"
  end
  on_intel do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.56/bizkernel-0.6.56-macos-x86_64.tar.gz"
    sha256 "a74109e8abfdf8abd87a59d83e659d49af9bb90b24ceacf4aa97ac3f3dc0a1cf"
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
    assert_equal "bk 0.6.56", shell_output("#{bin}/bk --version").strip
    assert_equal "bk-server 0.6.56", shell_output("#{bin}/bk-server --version").strip
    assert_equal "file-intake 0.6.56", shell_output("#{bin}/file-intake --version").strip
    assert_equal "im-transcribe 0.6.56", shell_output("#{bin}/im-transcribe --version").strip
    assert_equal "report-render 0.2.5", shell_output("#{bin}/report-render --version").strip
    assert_equal "voice-transcode 0.2.7", shell_output("#{bin}/voice-transcode --version").strip
    assert_equal "wechat-intake 0.6.56", shell_output("#{bin}/wechat-intake --version").strip
  end
end
