class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.139/slimfit-0.1.139-macos-universal.tar.gz"
  sha256 "0128a4d8c4687e2cf277b6234c152279782269dbe96821b69cdad0181092f377"
  version "0.1.139"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
