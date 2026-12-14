class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.14"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.14/hostvitals-0.1.14-macos-arm64.tar.gz"
    sha256 "f7b9fd37e6fb9b8a3ab2df407aab3eef7d86143bc8cea81561551163cf0582b6"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.14/hostvitals-0.1.14-macos-x86_64.tar.gz"
    sha256 "c3aee3bbe9b01d5c858c5cb7909a0e54c83013fc1ee30351d319d4c5c136458b"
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
