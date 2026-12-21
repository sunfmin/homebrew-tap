class Frictionfit < Formula
  # audience: agent
  # agent-when: Use when a task asks which tools' help agents found lacking on this host, i.e. where sessions read a tool's source (a checkout of factorium) instead of its help, or which tools agents missed (should have chosen and did not), or asks to count or show such frictions.
  desc "Finds where agents read a tool's source because its help fell short"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.139"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.139/frictionfit-0.1.139-macos-universal.tar.gz"
    sha256 "9b1cd0dc20bebc1f423ff8689cf6abdbae7744c624e1907236d68c1f48e89de5"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.139/frictionfit-0.1.139-linux-arm64.tar.gz"
      sha256 "f0cd0e86466efe60802bf7acaee793e1ccf4d6062c872314d40da3f32fe86c7b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.139/frictionfit-0.1.139-linux-x86_64.tar.gz"
      sha256 "9fdc0db6f51dc11979b2f402607a377599dc07096b01c884c4198b55aa0a7a7f"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
