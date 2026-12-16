class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.24"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.24/hostvitals-0.1.24-macos-arm64.tar.gz"
    sha256 "39a2ff98c02d58c4538c72ebc4094c8bb0cc9a20f6bb11d802425034089a61f6"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.24/hostvitals-0.1.24-macos-x86_64.tar.gz"
    sha256 "da1f71b910d57b704970ec9fd4a03ac1b262b60ca4cfd6e7e87b88631cd653f7"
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
