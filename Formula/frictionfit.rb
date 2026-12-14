class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.106"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.106/frictionfit-0.1.106-macos-universal.tar.gz"
    sha256 "46a805753de1ff60f33b77ef27668fcf141364fb00925c5d99100455b68375f1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.106/frictionfit-0.1.106-linux-arm64.tar.gz"
      sha256 "8e734909c4daad0fa1911959125144a6ba938fa9c716d666424e3f39711b7484"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.106/frictionfit-0.1.106-linux-x86_64.tar.gz"
      sha256 "331dd3636ee4749b865a63e2cf819a78418cf3c059666ac4cd589dba5bf75c61"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
