class Testopt < Formula
  # audience: agent
  # agent-when: Use when a task asks to make a Rust cargo-nextest suite faster without losing coverage, i.e. to find which tests cost the most wall time and why (fixed waits, processes, setup), time one test on a loaded host, see which tests cover the same lines, check a change kept every covered line, or resume an optimization from its ledger.
  desc "Finds where a nextest suite's time goes and checks a faster one keeps coverage"
  homepage "https://github.com/sunfmin/testopt"
  version "0.1.1"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/testopt/releases/download/v0.1.1/testopt-0.1.1-macos-arm64.tar.gz"
    sha256 "a9d3742b56c1f160d1963888564c52157a5675cd89c854ab7d83488540e7bf49"
  end
  on_intel do
    url "https://github.com/sunfmin/testopt/releases/download/v0.1.1/testopt-0.1.1-macos-x86_64.tar.gz"
    sha256 "f664544dde3938db5a65f472cba5fc6ced341cba6416abec9378b04f714fdf26"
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
