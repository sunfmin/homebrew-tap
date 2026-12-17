class Bizkernel < Formula
  desc "Records a business's facts on one server, with workers on your own machine"
  homepage "https://github.com/sunfmin/bizkernel-releases"
  version "0.6.47"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.47/bizkernel-0.6.47-macos-arm64.tar.gz"
    sha256 "c6f1938fc17e7d01193deb1339228e919d8fa034945c7b3ac54f50b672eb48d8"
  end
  on_intel do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.47/bizkernel-0.6.47-macos-x86_64.tar.gz"
    sha256 "f3a482a7211f79a77e03c25b3b00ce9691d689c1b338ade8204ad8b7527d0c03"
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
    assert_equal "bk 0.6.47", shell_output("#{bin}/bk --version").strip
    assert_equal "bk-server 0.6.47", shell_output("#{bin}/bk-server --version").strip
    assert_equal "file-intake 0.6.47", shell_output("#{bin}/file-intake --version").strip
    assert_equal "im-transcribe 0.6.47", shell_output("#{bin}/im-transcribe --version").strip
    assert_equal "report-render 0.2.4", shell_output("#{bin}/report-render --version").strip
    assert_equal "voice-transcode 0.2.4", shell_output("#{bin}/voice-transcode --version").strip
    assert_equal "wechat-intake 0.6.47", shell_output("#{bin}/wechat-intake --version").strip
  end
end
