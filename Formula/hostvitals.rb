class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.20"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.20/hostvitals-0.1.20-macos-arm64.tar.gz"
    sha256 "51195848045fbe08d8283d05627b33e70eb3b787610d4a8755a43bb2b6fe15be"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.20/hostvitals-0.1.20-macos-x86_64.tar.gz"
    sha256 "b6c2a7591e06273f679f3dd603f8ef3c5be8195f90a00b9cbe0e3e808f278980"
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
