class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.30"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.30/hostvitals-0.1.30-macos-arm64.tar.gz"
    sha256 "de15d6395b8cc4d150655be75cf49403ec20d5cd2e97d247bbebc9992834fdf0"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.30/hostvitals-0.1.30-macos-x86_64.tar.gz"
    sha256 "2baa80c913e929d6e912f16c5c13c26e81d18a9312701d66f4fb48967d36045f"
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
