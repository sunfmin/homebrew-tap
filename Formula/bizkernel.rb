class Bizkernel < Formula
  desc "Business kernel: bk, bk-server and the workers that run on your machine"
  homepage "https://github.com/sunfmin/bizkernel-releases"
  version "0.6.27"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.27/bizkernel-0.6.27-macos-arm64.tar.gz"
    sha256 "ac1a099e3b13a795a84e5e63488b5e78627fd73fc14f4fe2a338dd6e2c63320e"
  end
  on_intel do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.27/bizkernel-0.6.27-macos-x86_64.tar.gz"
    sha256 "7bf5c64496bea01966fe3fd7c6ad850525a4fe4fcc2a9d1bdf18f9a524d343cd"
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
    assert_equal "bk 0.6.27", shell_output("#{bin}/bk --version").strip
    assert_equal "bk-server 0.6.27", shell_output("#{bin}/bk-server --version").strip
    assert_equal "file-intake 0.6.27", shell_output("#{bin}/file-intake --version").strip
    assert_equal "im-transcribe 0.6.27", shell_output("#{bin}/im-transcribe --version").strip
    assert_equal "report-render 0.2.3", shell_output("#{bin}/report-render --version").strip
    assert_equal "voice-transcode 0.2.3", shell_output("#{bin}/voice-transcode --version").strip
    assert_equal "wechat-intake 0.6.27", shell_output("#{bin}/wechat-intake --version").strip
  end
end
