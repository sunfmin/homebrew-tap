class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.115"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.115/hoist-0.1.115-macos-universal.tar.gz"
    sha256 "2b1b6df97c885009e79df42b5882ead14f09928c997d10bec2f6e5cf96c83918"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.115/hoist-0.1.115-linux-arm64.tar.gz"
      sha256 "36b96c3378bf777e7ad602042a51cb4c260abaa82991553a018fce9707d92ec6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.115/hoist-0.1.115-linux-x86_64.tar.gz"
      sha256 "72cd116a05f7d42537a64f2bd606f114f53fc2e5c14f5fb4aefe0985d16b4959"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
