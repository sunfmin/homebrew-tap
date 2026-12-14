class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.96"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.96/hoist-0.1.96-macos-universal.tar.gz"
    sha256 "d848a6713f8d2ab9641a8df6e60ffbec180a8583bd1d81776f8f16022eaad682"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.96/hoist-0.1.96-linux-arm64.tar.gz"
      sha256 "cbf08223e3d83afeb71a78bb68c4d367ac8870d8c6550e4fca6b485e24d1ec98"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.96/hoist-0.1.96-linux-x86_64.tar.gz"
      sha256 "9c3b126e05a7fa1615c992d05ad17f29f14ee0f45178dcd0312536e49ca577a8"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
