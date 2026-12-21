class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.117"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.117/hoist-0.1.117-macos-universal.tar.gz"
    sha256 "a186fbb832e9332dc37e6aff74964a2c93130cdd49fa5aa35701ff90b72f505e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.117/hoist-0.1.117-linux-arm64.tar.gz"
      sha256 "b5f388100c24f288e6b9ef4f6339136276b5b65880bda5c83005b92ed2573558"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.117/hoist-0.1.117-linux-x86_64.tar.gz"
      sha256 "cb4592b8df169046025367ec094ec737e334cb5b4f1054cc57908c59623dfb27"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
