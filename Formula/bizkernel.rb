class Bizkernel < Formula
  desc "Business kernel: bk, bk-server and the workers that run on your machine"
  homepage "https://github.com/sunfmin/bizkernel-releases"
  version "0.6.9"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.9/bizkernel-0.6.9-macos-arm64.tar.gz"
    sha256 "96da80e29b9605f7373ae35d18e253cdd7ce13f15642f6e4dd73f2db0642f8dc"
  end
  on_intel do
    url "https://github.com/sunfmin/bizkernel-releases/releases/download/v0.6.9/bizkernel-0.6.9-macos-x86_64.tar.gz"
    sha256 "9f767302ce671905d020c6bfb3810d0c6ef112462e6e98974c5bdefc777d7988"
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
    assert_equal "bk 0.6.9", shell_output("#{bin}/bk --version").strip
    assert_equal "bk-server 0.6.9", shell_output("#{bin}/bk-server --version").strip
    assert_equal "file-intake 0.6.9", shell_output("#{bin}/file-intake --version").strip
    assert_equal "im-transcribe 0.6.9", shell_output("#{bin}/im-transcribe --version").strip
    assert_equal "report-render 0.2.3", shell_output("#{bin}/report-render --version").strip
    assert_equal "voice-transcode 0.2.3", shell_output("#{bin}/voice-transcode --version").strip
    assert_equal "wechat-intake 0.6.9", shell_output("#{bin}/wechat-intake --version").strip
  end
end
