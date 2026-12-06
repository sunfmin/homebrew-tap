class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.108/slimfit-0.1.108-macos-universal.tar.gz"
  sha256 "6f39d983d2122e2ce0ca5dc32c161256aca551039654deddbe1e42e3a6a321ab"
  version "0.1.108"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
