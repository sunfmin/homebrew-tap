class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.108"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.108/hoist-0.1.108-macos-universal.tar.gz"
    sha256 "c2f0ca511b5e58fad76d1b86da692e37efc4bd2b271c06f91e82a955104f227d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.108/hoist-0.1.108-linux-arm64.tar.gz"
      sha256 "8523d7906b114945523111eea350e88ff7fd0b7a0fe24924945bd8a74e7ba1de"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.108/hoist-0.1.108-linux-x86_64.tar.gz"
      sha256 "431f1f1b20aa7fd6959808159f738b253b846725cab5bcccb9a7f9e928a4170a"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
