class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.107"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.107/hoist-0.1.107-macos-universal.tar.gz"
    sha256 "23f57fc5e3336f2496cfdcec41ae7e74d16cd87e9dab0c1242029f49a0bb3259"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.107/hoist-0.1.107-linux-arm64.tar.gz"
      sha256 "32059347866aa537723a6c50fb10f015a1ec40d6a6968b4629155f91782c7b29"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.107/hoist-0.1.107-linux-x86_64.tar.gz"
      sha256 "bbc5ec6f844971418733f2ad796e7a8b5e1a123ff72afafe963c8cc84dfe8afa"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
