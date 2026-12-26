class Drumbeat < Formula
  # audience: agent
  # agent-when: Use when a task plans, drafts, hands off, tracks or judges the promotion of a product (posts, articles, search pages, creators), or asks which channel brings downloads or orders.
  desc "Runs a product's promotion as experiments and says which channels bring orders"
  homepage "https://github.com/sunfmin/drumbeat"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/drumbeat-v0.1.6/drumbeat-0.1.6-macos-arm64.tar.gz"
  version "0.1.6"
  sha256 "0bf6798b40d9309c27cf239ea9600ea1ce7f99661336124d48a1a6a38b5a959f"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "drumbeat"
  end

  test do
    assert_equal "drumbeat #{version}", shell_output("#{bin}/drumbeat --version").strip
  end
end
