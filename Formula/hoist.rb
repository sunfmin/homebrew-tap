class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.98"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.98/hoist-0.1.98-macos-universal.tar.gz"
    sha256 "3577ccbafe2d948185ce0adc530f17bf527ca12009b8bced999fd4e7543670c9"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.98/hoist-0.1.98-linux-arm64.tar.gz"
      sha256 "cf272b1a6fc77432437b6994dea694202d8dcac719af319ddff295a997c1edc5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.98/hoist-0.1.98-linux-x86_64.tar.gz"
      sha256 "885f1a412eed63ac5473c08e8031e9c79c776834cce4994b246fabfb81099de7"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
