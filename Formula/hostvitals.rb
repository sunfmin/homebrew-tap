class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.29"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.29/hostvitals-0.1.29-macos-arm64.tar.gz"
    sha256 "8b34bb09957b676e3c310f725e9ebe4f018b0a9ca782b614ceaf655dd84cfeb8"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.29/hostvitals-0.1.29-macos-x86_64.tar.gz"
    sha256 "94213ae61b671b5544920c8e026453cd7d0b3de16bac7df2b30bd53c52f5b095"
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
