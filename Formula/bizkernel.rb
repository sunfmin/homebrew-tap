class Bizkernel < Formula
  desc "Business kernel: bk, bk-server and the workers that run on your machine"
  homepage "https://github.com/sunfmin/bizkernel-releases"
  version "0.6.13"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.13/bizkernel-0.6.13-macos-arm64.tar.gz"
    sha256 "48d8925a44d0e04491fd9ed43d3634dfbbdab1e0190bc93ea53a5803df64f959"
  end
  on_intel do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.13/bizkernel-0.6.13-macos-x86_64.tar.gz"
    sha256 "a394dc56d1c929097aa4e4fa20e624f6336e2e391378517774ce8de1e379e47b"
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
    assert_equal "bk 0.6.13", shell_output("#{bin}/bk --version").strip
    assert_equal "bk-server 0.6.13", shell_output("#{bin}/bk-server --version").strip
    assert_equal "file-intake 0.6.13", shell_output("#{bin}/file-intake --version").strip
    assert_equal "im-transcribe 0.6.13", shell_output("#{bin}/im-transcribe --version").strip
    assert_equal "report-render 0.2.3", shell_output("#{bin}/report-render --version").strip
    assert_equal "voice-transcode 0.2.3", shell_output("#{bin}/voice-transcode --version").strip
    assert_equal "wechat-intake 0.6.13", shell_output("#{bin}/wechat-intake --version").strip
  end
end
