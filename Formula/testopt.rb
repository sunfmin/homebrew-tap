class Testopt < Formula
  # audience: agent
  # agent-when: Use when a task asks to make a Rust cargo-nextest suite faster without losing coverage, i.e. to find which tests cost the most wall time and why (fixed waits, processes, setup), time one test on a loaded host, see which tests cover the same lines, check a change kept every covered line, or resume an optimization from its ledger.
  desc "Finds where a nextest suite's time goes and checks a faster one keeps coverage"
  homepage "https://github.com/sunfmin/testopt"
  version "0.1.5"

  depends_on :macos

  on_arm do
    url "https://github.com/sunfmin/testopt/releases/download/v0.1.5/testopt-0.1.5-macos-arm64.tar.gz"
    sha256 "4e3bb86148483b173a2ccd0ea8aeaaa3c6cf36c18af97151bf94a06a9cef9073"
  end
  on_intel do
    url "https://github.com/sunfmin/testopt/releases/download/v0.1.5/testopt-0.1.5-macos-x86_64.tar.gz"
    sha256 "735a0ba45f305ff35b289813fa740027a2f3e215afa87472d233308a010f78a4"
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
