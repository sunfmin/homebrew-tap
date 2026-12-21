# audience: agent
class Wxread < Formula
  desc "Reads WeChat for Mac 4.x data directly, for an agent"
  homepage "https://github.com/sunfmin/wxread"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/wxread-v0.1.65/wxread-0.1.65-macos-universal.tar.gz"
  sha256 "28f46ea8c1a65e4c1cba80abcd9fedf27c1648d6123c01f8558ec5045b1869d5"
  version "0.1.65"
  license "Apache-2.0"

  depends_on :macos

  def install
    bin.install "wxread"
  end

  def caveats
    <<~EOS
      wxread reads WeChat's databases with their keys, which only the running
      WeChat holds and only root can read. Homebrew cannot get them: once,
      with WeChat logged in, run
        sudo wxread keys
      and store what it prints (`wxread keys --help` says how, and what to
      do in this release). Then `wxread doctor` names whatever else is
      missing, with its fix.
    EOS
  end

  test do
    assert_equal "wxread #{version}", shell_output("#{bin}/wxread --version").strip
  end
end
