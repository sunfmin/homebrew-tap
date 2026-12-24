class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.123"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.123/hoist-0.1.123-macos-universal.tar.gz"
    sha256 "0015b44ca64fbb51e1081055bf532579cdad14f3b8da5cf00221fd915721ea12"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.123/hoist-0.1.123-linux-arm64.tar.gz"
      sha256 "54c0bcfd8e23545e68928e50ca9621bf0f3cf339a207df48369f54e80b6b46fd"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.123/hoist-0.1.123-linux-x86_64.tar.gz"
      sha256 "953727f3b00ae38125d8b64699e734960917d870da939011299d1a34a2acc5b7"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
