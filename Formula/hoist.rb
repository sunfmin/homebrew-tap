class Hoist < Formula
  # audience: agent
  # agent-when: Use when a task puts a service's binary into production on cloud virtual machines, runs its database migration before a release, rolls a release onto its instances or back, reads what runs, or writes, checks or changes its hoist.toml (regions, scaling, load balancer, Postgres, bucket, the secrets its instances read from 1Password).
  desc "Deploys a service to cloud VMs: migrations, rollouts, rollbacks and secrets"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.95"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.95/hoist-0.1.95-macos-universal.tar.gz"
    sha256 "19b7e65fa22f16e9587e04cbb4b0c5a2df0810807374faa194c829fda66338b0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.95/hoist-0.1.95-linux-arm64.tar.gz"
      sha256 "cf3de320a581ea35ce04f37bdf87ddc590dd0645d55ae7140485201480d110d6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.95/hoist-0.1.95-linux-x86_64.tar.gz"
      sha256 "2138633e67939a374c8230f1c454f58bfae8ec8d304514164640ddcb11cc8dac"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
