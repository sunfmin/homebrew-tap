class Bizkernel < Formula
  desc "Business kernel: bk, bk-server and the workers that run on your machine"
  homepage "https://github.com/sunfmin/bizkernel-releases"
  version "0.6.34"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.34/bizkernel-0.6.34-macos-arm64.tar.gz"
    sha256 "dc12fe3f3a759f2bb1c9d9785ca34f7e7a2c4e09e64f260ae034037fe2531a10"
  end
  on_intel do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.34/bizkernel-0.6.34-macos-x86_64.tar.gz"
    sha256 "aed93b037de901e75aa85956953a7975e2679fc2792bc538c5875317d735f415"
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
    assert_equal "bk 0.6.34", shell_output("#{bin}/bk --version").strip
    assert_equal "bk-server 0.6.34", shell_output("#{bin}/bk-server --version").strip
    assert_equal "file-intake 0.6.34", shell_output("#{bin}/file-intake --version").strip
    assert_equal "im-transcribe 0.6.34", shell_output("#{bin}/im-transcribe --version").strip
    assert_equal "report-render 0.2.3", shell_output("#{bin}/report-render --version").strip
    assert_equal "voice-transcode 0.2.3", shell_output("#{bin}/voice-transcode --version").strip
    assert_equal "wechat-intake 0.6.34", shell_output("#{bin}/wechat-intake --version").strip
  end
end
