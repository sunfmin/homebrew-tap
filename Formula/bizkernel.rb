class Bizkernel < Formula
  desc "Business kernel: bk, bk-server and the workers that run on your machine"
  homepage "https://github.com/sunfmin/bizkernel-releases"
  version "0.6.29"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.29/bizkernel-0.6.29-macos-arm64.tar.gz"
    sha256 "b70f390b42c62f5ad05a3901831fc92f132bee1308a75515eb1bfe9f29c7737b"
  end
  on_intel do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.29/bizkernel-0.6.29-macos-x86_64.tar.gz"
    sha256 "a218ed548c659fc261181016da66fdedad5f1cfeb26d1ce40b0f8453de0157ba"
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
    assert_equal "bk 0.6.29", shell_output("#{bin}/bk --version").strip
    assert_equal "bk-server 0.6.29", shell_output("#{bin}/bk-server --version").strip
    assert_equal "file-intake 0.6.29", shell_output("#{bin}/file-intake --version").strip
    assert_equal "im-transcribe 0.6.29", shell_output("#{bin}/im-transcribe --version").strip
    assert_equal "report-render 0.2.3", shell_output("#{bin}/report-render --version").strip
    assert_equal "voice-transcode 0.2.3", shell_output("#{bin}/voice-transcode --version").strip
    assert_equal "wechat-intake 0.6.29", shell_output("#{bin}/wechat-intake --version").strip
  end
end
