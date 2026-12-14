class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.197/slimfit-0.1.197-macos-universal.tar.gz"
  sha256 "3ef4726ee12d13617e3c26675b8618967ff8b4a218908b5fa5c667a3e537d808"
  version "0.1.197"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
