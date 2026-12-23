class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.38"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.38/hostvitals-0.1.38-macos-arm64.tar.gz"
    sha256 "9a5d270e7841d8dddb5a0f34f5523348251a48892476ac0253f43a9242d7179d"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.38/hostvitals-0.1.38-macos-x86_64.tar.gz"
    sha256 "10d316d81b99e388ec5c86efeb94ac6cd83b9b30a6aba3e1a2d0f9b190277fd8"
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
