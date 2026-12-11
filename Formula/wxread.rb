class Wxread < Formula
  desc "Agent CLI that reads WeChat for Mac 4.x directly"
  homepage "https://github.com/sunfmin/wxread"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/wxread-v0.1.30/wxread-0.1.30-macos-universal.tar.gz"
  sha256 "4adfa568fffde1dca45c333ebcb91377a5deef245ce626cebb36b93c071b02a2"
  version "0.1.30"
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
