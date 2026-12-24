class Testopt < Formula
  # audience: agent
  # agent-when: Use when a task asks to make a Rust cargo-nextest suite faster without losing coverage, i.e. to find which tests cost the most wall time and why (fixed waits, processes, setup), time one test on a loaded host, see which tests cover the same lines, check a change kept every covered line, or resume an optimization from its ledger.
  desc "Finds where a nextest suite's time goes and checks a faster one keeps coverage"
  homepage "https://github.com/sunfmin/testopt"
  version "0.1.10"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/testopt/releases/download/v0.1.10/testopt-0.1.10-macos-arm64.tar.gz"
    sha256 "68e4da40e8f09910d9096d546f454d5dcf79bdbb987b86b2e32d31027a4b01e9"
  end
  on_intel do
    url "https://github.com/sunfmin/testopt/releases/download/v0.1.10/testopt-0.1.10-macos-x86_64.tar.gz"
    sha256 "b6a1a7970bc1873f52bc994e21f593b18874e0d67222776dd62918f0f6396f48"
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
