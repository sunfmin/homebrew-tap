class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.13"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.13/hostvitals-0.1.13-macos-arm64.tar.gz"
    sha256 "294b7c18fde04159355a0ece25dfe9eddd8ea939440b4a4cf3e940180d02e795"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.13/hostvitals-0.1.13-macos-x86_64.tar.gz"
    sha256 "f9d5331db40d9a00d94e2ef70f18bd4c5e0bc41264213cbf7c1ecb61f42b143c"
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
