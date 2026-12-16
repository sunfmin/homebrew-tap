class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when asked what is using a Mac's CPU, memory, disk, network or battery, why the Mac is slow, hot or its fans loud, or to profile a process ("profile PID"). Observes them read-only; not for downloads, speed tests or disk-space cleanup.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.23"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.23/hostvitals-0.1.23-macos-arm64.tar.gz"
    sha256 "585683c5e9fb025eaa67f1c90b470f38aa933ef9d49f0e7deccd34c75343b76a"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.23/hostvitals-0.1.23-macos-x86_64.tar.gz"
    sha256 "390157fd2ebecd9b4337d0db02bbb8e64745dc3974253ba198651e569588029c"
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
