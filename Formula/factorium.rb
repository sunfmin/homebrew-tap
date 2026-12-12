class Factorium < Formula
  desc "Runs AI coding agents on one machine while nobody watches"
  homepage "https://github.com/sunfmin/factorium"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-v0.1.301/factorium-0.1.301-macos-universal.tar.gz"
  sha256 "7dc85f03d6a9262c1077879bb348049d61a6d71a027ba1098a6a020b8f2a9624"
  version "0.1.301"

  depends_on :macos
  on_arm do
    depends_on "sunfmin/tap/factorium-rex"
  end

  def install
    bin.install "factorium"
  end

  def caveats
    <<~EOS
      factorium starts its sessions through Rex Server (factorium-rex):
        macOS desktop: brew install --cask rex-app
        headless host: rex server install
      To use Orca instead:
        brew install sunfmin/tap/factorium-orca
        brew install --cask stablyai/orca/orca
      Engine accounts are stablehand's:
        brew install sunfmin/tap/stablehand
    EOS
  end

  test do
    assert_equal "factorium #{version}", shell_output("#{bin}/factorium --version").strip
  end
end
