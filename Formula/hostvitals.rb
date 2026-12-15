class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.19"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.19/hostvitals-0.1.19-macos-arm64.tar.gz"
    sha256 "ea6a51f20b8dddfd789afdf038e01c744bea5bbe28fa539cd766960782f881fd"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.19/hostvitals-0.1.19-macos-x86_64.tar.gz"
    sha256 "a664a89aee9107431315fb4a5efa8f30d96b72413037cc4b783629144ff21ecf"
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
