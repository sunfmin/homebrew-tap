class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.99"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.99/hoist-0.1.99-macos-universal.tar.gz"
    sha256 "0334d29e7418bbf19f2676568fef07d9378e62b8c66c604f304e9f5d7e6b2731"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.99/hoist-0.1.99-linux-arm64.tar.gz"
      sha256 "3babc1aac27daa506c644013c4c8f7fff2a2a87d6f247b01d69c69042473af7f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.99/hoist-0.1.99-linux-x86_64.tar.gz"
      sha256 "30da43f41e04279b9292601d6af0bbe6c8c941111ddece7eaa45f5bed454f92d"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
