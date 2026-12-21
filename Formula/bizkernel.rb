class Bizkernel < Formula
  desc "Records a business's facts on one server, with workers on your own machine"
  homepage "https://github.com/sunfmin/bizkernel-releases"
  version "0.6.52"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.52/bizkernel-0.6.52-macos-arm64.tar.gz"
    sha256 "3d79e8ce93078094f6b53a10561d45ae2f57d078f37924601ec1edfce4f709ea"
  end
  on_intel do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.52/bizkernel-0.6.52-macos-x86_64.tar.gz"
    sha256 "fd6fc77c8a2267a23daa1be404ff566b29f3ba11e12d3886f8543bf2f899c826"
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
    assert_equal "bk 0.6.52", shell_output("#{bin}/bk --version").strip
    assert_equal "bk-server 0.6.52", shell_output("#{bin}/bk-server --version").strip
    assert_equal "file-intake 0.6.52", shell_output("#{bin}/file-intake --version").strip
    assert_equal "im-transcribe 0.6.52", shell_output("#{bin}/im-transcribe --version").strip
    assert_equal "report-render 0.2.5", shell_output("#{bin}/report-render --version").strip
    assert_equal "voice-transcode 0.2.7", shell_output("#{bin}/voice-transcode --version").strip
    assert_equal "wechat-intake 0.6.52", shell_output("#{bin}/wechat-intake --version").strip
  end
end
