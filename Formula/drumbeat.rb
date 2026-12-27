class Drumbeat < Formula
  # audience: agent
  # agent-when: Use when planning, drafting, tracking or judging a product's promotion, or asking which channel brings orders.
  desc "Runs a product's promotion as experiments and says which channels bring orders"
  homepage "https://github.com/sunfmin/drumbeat"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/drumbeat-v0.1.8/drumbeat-0.1.8-macos-arm64.tar.gz"
  version "0.1.8"
  sha256 "71ae6a332af1c850fa290573e18e4732bfc94a58c00d2be58b32ddc0c487ec40"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "drumbeat"
  end

  test do
    assert_equal "drumbeat #{version}", shell_output("#{bin}/drumbeat --version").strip
  end
end
