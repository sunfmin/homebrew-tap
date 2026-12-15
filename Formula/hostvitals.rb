class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.21"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.21/hostvitals-0.1.21-macos-arm64.tar.gz"
    sha256 "0200e2ce52b4f16d82daf4a8b193d8341d1fdc73b15cb6875e39432d18352b40"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.21/hostvitals-0.1.21-macos-x86_64.tar.gz"
    sha256 "eb893658cc6851b3b9a164b85127df627e4bc55e70e814805c7bc4c60a1e88f9"
  end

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
