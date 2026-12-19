class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.133"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.133/frictionfit-0.1.133-macos-universal.tar.gz"
    sha256 "678fd3833da1e1882693ade460b06fe51a9c6dad32d18b677a2478cbcf6283e4"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.133/frictionfit-0.1.133-linux-arm64.tar.gz"
      sha256 "a4284349f9e7cff415c1a4361b636b236fcb2b44a874f6dc19ea881e556475ec"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.133/frictionfit-0.1.133-linux-x86_64.tar.gz"
      sha256 "902df3b4315bbb69f9e0e70e4058980b6b6912c09647c29ccbe76d5da392339e"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
