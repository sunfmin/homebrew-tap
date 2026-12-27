class Hostvitals < Formula
  # audience: agent
  # agent-when: Use when a Mac is slow, hot or loud, or to see what uses its CPU, memory, disk, network or battery, or profile a process.
  desc "Reads a Mac's CPU, memory, disk and process health without changing anything"
  homepage "https://github.com/sunfmin/hostvitals"
  version "0.1.41"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.41/hostvitals-0.1.41-macos-arm64.tar.gz"
    sha256 "678d3b404f2b68142797990dfcbbd9575213000d510231835a62d7133f334dc0"
  end
  on_intel do
    url "https://github.com/sunfmin/hostvitals/releases/download/v0.1.41/hostvitals-0.1.41-macos-x86_64.tar.gz"
    sha256 "aa83cd8726a9d8aa9b7384ecf198a9b504522bd34afa7519322ab4dd449d6df6"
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
