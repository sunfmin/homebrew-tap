class Bizkernel < Formula
  desc "Records a business's facts on one server, with workers on your own machine"
  homepage "https://github.com/sunfmin/bizkernel-releases"
  version "0.6.44"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.44/bizkernel-0.6.44-macos-arm64.tar.gz"
    sha256 "5108de1eb3474524ddb243081b6df562fe8fdfaffd5d1f273961a3b789aaee9b"
  end
  on_intel do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.44/bizkernel-0.6.44-macos-x86_64.tar.gz"
    sha256 "a8340f461f24628cc63b668559106c2cd587e2ff121f8c63a2bdf86d5dfd1325"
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
    assert_equal "bk 0.6.44", shell_output("#{bin}/bk --version").strip
    assert_equal "bk-server 0.6.44", shell_output("#{bin}/bk-server --version").strip
    assert_equal "file-intake 0.6.44", shell_output("#{bin}/file-intake --version").strip
    assert_equal "im-transcribe 0.6.44", shell_output("#{bin}/im-transcribe --version").strip
    assert_equal "report-render 0.2.4", shell_output("#{bin}/report-render --version").strip
    assert_equal "voice-transcode 0.2.4", shell_output("#{bin}/voice-transcode --version").strip
    assert_equal "wechat-intake 0.6.44", shell_output("#{bin}/wechat-intake --version").strip
  end
end
