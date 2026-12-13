class Dockhand < Formula
  desc "Operate Mac development hosts and Linux relays"
  homepage "https://github.com/sunfmin/dockhand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/dockhand-v0.1.2/dockhand-0.1.2-macos-arm64.tar.gz"
  sha256 "4513f64089eff596cd087b644994758fd41eec8e1b5ae22cae1b7f5a76f2161b"
  version "0.1.2"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "dockhand"
  end

  test do
    assert_equal "dockhand #{version}", shell_output("#{bin}/dockhand --version").strip
  end
end
