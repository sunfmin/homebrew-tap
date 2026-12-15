class Testopt < Formula
  # audience: agent
  # agent-when: Use when a task asks to make a Rust cargo-nextest suite faster without losing coverage, i.e. to find which tests cost the most wall time and why (fixed waits, processes, setup), time one test on a loaded host, see which tests cover the same lines, check a change kept every covered line, or resume an optimization from its ledger.
  desc "Finds where a nextest suite's time goes and checks a faster one keeps coverage"
  homepage "https://github.com/sunfmin/testopt"
  version "0.1.3"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/testopt/releases/download/v0.1.3/testopt-0.1.3-macos-arm64.tar.gz"
    sha256 "4d1969e4605999e268d3ebd3c6593966aa24a73adfa88211f3c905156e4a6ece"
  end
  on_intel do
    url "https://github.com/sunfmin/testopt/releases/download/v0.1.3/testopt-0.1.3-macos-x86_64.tar.gz"
    sha256 "e4f60f2cd288c4f2b058e56468154b052584683fea2c7951075d0f69aa408240"
  end

  def install
    bin.install "testopt"
  end

  def caveats
    <<~EOS
      testopt drives the target workspace's own cargo. Every command needs
      cargo-nextest; covers and check also need cargo-llvm-cov and llvm-tools:
        cargo install cargo-nextest --locked
        cargo install cargo-llvm-cov --version 0.9.1 --locked
        rustup component add llvm-tools
      --tmux needs tmux.
    EOS
  end

  test do
    assert_equal "testopt #{version}", shell_output("#{bin}/testopt --version").strip
  end
end
