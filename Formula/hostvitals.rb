class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.37"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.37/hostvitals-0.1.37-macos-arm64.tar.gz"
    sha256 "9fd4e380e98ee19fdbbee7f3d719fc0139bc73dcb51ae570b8a1229da05b9273"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.37/hostvitals-0.1.37-macos-x86_64.tar.gz"
    sha256 "0e68594c79431fa60bf525aa02c1baf3f1925b380a95b4f5142894ce6c3eb70e"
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
