class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.105"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.105/hoist-0.1.105-macos-universal.tar.gz"
    sha256 "87ee088145718b48e11ca9a225c03306927d8826fcf175a3bf97bc84538fb336"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.105/hoist-0.1.105-linux-arm64.tar.gz"
      sha256 "b0699cc89d2776c5cdbd0b5d33a39f2b287588ee729a9d0ff35f3c8c08b67055"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.105/hoist-0.1.105-linux-x86_64.tar.gz"
      sha256 "2f154fa012533be3e3681d87fd5489ef91cc21ec4446491186070b9520bbf089"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
