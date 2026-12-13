class Dockhand < Formula
  desc "Operate Mac development hosts and Linux relays"
  homepage "https://github.com/sunfmin/dockhand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/dockhand-v0.1.1/dockhand-0.1.1-macos-arm64.tar.gz"
  sha256 "8c8bc4123cdab8b369a620ca18857d795bb7b21dc4538689af8e97f15eaa361a"
  version "0.1.1"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "dockhand"
  end

  test do
    assert_equal "dockhand #{version}", shell_output("#{bin}/dockhand --version").strip
  end
end
