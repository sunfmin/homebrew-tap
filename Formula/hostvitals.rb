class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when a Mac is slow, hot or loud, or to see what uses its CPU, memory, disk, network or battery, or profile a process.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.43"
  license "MIT"

  depends_on :macos

  url "https://github.com/sunfmin/homebrew-tap/releases/download/hostvitals-v0.1.43/hostvitals-0.1.43-macos-universal.tar.gz"
  sha256 "bfebcac64d1005f0c4da4ca09cea6acddddc0c32f4ba817368adc040622eac2f"

  def install
    bin.install "hostvitals"
  end

  def caveats
    <<~EOS
      Some measurements need root and are skipped without it.
      hostvitals never runs sudo itself; skipped measurements name the command
      you can choose to run. Start with `hostvitals --help`, then
      `hostvitals doctor` to check this Mac's observation capabilities.
    EOS
  end

  test do
    assert_equal "hostvitals #{version}", shell_output("#{bin}/hostvitals --version").strip
  end
end
