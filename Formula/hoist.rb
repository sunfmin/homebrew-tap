class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.111"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.111/hoist-0.1.111-macos-universal.tar.gz"
    sha256 "ae9c7145d9887b3a2136fb9ae4a4f57007b30b887fc6c0d6931feb6543fa3545"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.111/hoist-0.1.111-linux-arm64.tar.gz"
      sha256 "d702fd083f45cd8154dac22c75f3c0ab7070825a8f31b45b4f09c733b27477ac"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.111/hoist-0.1.111-linux-x86_64.tar.gz"
      sha256 "b86e2bf6cefd00a48da9abc72306bb7aab8064d2b0cadccffb390624cdfe70fd"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
