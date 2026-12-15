class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.18"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.18/hostvitals-0.1.18-macos-arm64.tar.gz"
    sha256 "5025c6de03f5f241a6e86f1c3905ddde87aad1bf7e18577468fbe67855ee8916"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.18/hostvitals-0.1.18-macos-x86_64.tar.gz"
    sha256 "d674b414df3369872e56c8c5a48587bb189038c3676c2732bec6d4dec10c050a"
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
