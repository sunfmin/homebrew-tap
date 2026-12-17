class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.28"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.28/hostvitals-0.1.28-macos-arm64.tar.gz"
    sha256 "59abf346ffd33bf868279ad4918b677b56cd2433c93da3b7de538be034cbbb98"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.28/hostvitals-0.1.28-macos-x86_64.tar.gz"
    sha256 "c575afed0eb274526fe8a047815541cecb465ea152f346a29ed95c361381adb4"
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
