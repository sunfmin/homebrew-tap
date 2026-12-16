class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.110"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.110/hoist-0.1.110-macos-universal.tar.gz"
    sha256 "cd481ec82d1d1b9b99f8d30cf2d87de64a825c4a488bcf2d283302e2c74a9e85"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.110/hoist-0.1.110-linux-arm64.tar.gz"
      sha256 "9b30d3291d4876744e09f082853311de48b9783e2429bacd66715d210ff587da"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.110/hoist-0.1.110-linux-x86_64.tar.gz"
      sha256 "72e2f0c897956eb80246feb281e0889db16a9005fbc09f31beff69126b025abe"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
