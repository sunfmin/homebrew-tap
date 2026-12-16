class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.126"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.126/frictionfit-0.1.126-macos-universal.tar.gz"
    sha256 "55c8306c83a0ad450cc016149ce83665b06963b88526f4723dd540be527dff7c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.126/frictionfit-0.1.126-linux-arm64.tar.gz"
      sha256 "2f820be296009ef7ca428f5ac7d7e9db44082072dd897da5db6810c4f63c40eb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.126/frictionfit-0.1.126-linux-x86_64.tar.gz"
      sha256 "f738882dfe5e2fa249b542770e2ec6f1b458325bf881e2efbdf726462a562dc4"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
