class Bizkernel < Formula
  desc "Business kernel: bk, bk-server and the workers that run on your machine"
  homepage "https://github.com/sunfmin/bizkernel-releases"
  version "0.6.26"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.26/bizkernel-0.6.26-macos-arm64.tar.gz"
    sha256 "a3fcaf6d7817b15db78710cef1d5263c165f08daad47158dc60d22c9ebe74fa7"
  end
  on_intel do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.26/bizkernel-0.6.26-macos-x86_64.tar.gz"
    sha256 "36fdd4f32ab5e138e8ba4923d22f9d5a78092ec1795588cd86ee26735d3ba4e9"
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
    assert_equal "bk 0.6.26", shell_output("#{bin}/bk --version").strip
    assert_equal "bk-server 0.6.26", shell_output("#{bin}/bk-server --version").strip
    assert_equal "file-intake 0.6.26", shell_output("#{bin}/file-intake --version").strip
    assert_equal "im-transcribe 0.6.26", shell_output("#{bin}/im-transcribe --version").strip
    assert_equal "report-render 0.2.3", shell_output("#{bin}/report-render --version").strip
    assert_equal "voice-transcode 0.2.3", shell_output("#{bin}/voice-transcode --version").strip
    assert_equal "wechat-intake 0.6.26", shell_output("#{bin}/wechat-intake --version").strip
  end
end
