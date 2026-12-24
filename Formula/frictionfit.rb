class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.147"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.147/frictionfit-0.1.147-macos-universal.tar.gz"
    sha256 "f4a23268129c5c3be5ac4227dfdd8796a978516325998737bee3769891f09510"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.147/frictionfit-0.1.147-linux-arm64.tar.gz"
      sha256 "8a0e47d1eb396d5a2e9df83862a135ea659550ad4b46c3c8f69abd51e7834b28"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.147/frictionfit-0.1.147-linux-x86_64.tar.gz"
      sha256 "e1ca487306d5bc95ae0d3dff3faed5ac7bd0192ac8ba3ab9a0dcf391e41fd95a"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
