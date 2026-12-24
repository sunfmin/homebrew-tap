class Drumbeat < Formula
  # audience: agent
  # agent-when: Use when a task plans, drafts, hands off, tracks or judges the promotion of a product (posts, articles, search pages, creators), or asks which channel brings downloads or orders.
  desc "Runs a product's promotion as experiments and says which channels bring orders"
  homepage "https://github.com/sunfmin/drumbeat"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/drumbeat-v0.1.4/drumbeat-0.1.4-macos-arm64.tar.gz"
  version "0.1.4"
  sha256 "cbedcca3d4dae4744bfaa11a761973666a32349a134a5aad3a45204394957945"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "drumbeat"
  end

  test do
    assert_equal "drumbeat #{version}", shell_output("#{bin}/drumbeat --version").strip
  end
end
