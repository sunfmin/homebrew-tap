class Inspectvideo < Formula
  # audience: agent
  desc "Turns an online video into speech and on-screen text a model can answer from"
  homepage "https://github.com/sunfmin/inspectvideo"
  version "0.2.17"

  depends_on "ffmpeg"
  depends_on "llama.cpp"
  depends_on "whisper-cpp"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.17/inspectvideo-0.2.17-macos-arm64.tar.gz"
      sha256 "875814e67e448f0e706de21beb8aea9500f723441c06a8e1c46665134c064522"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.17/inspectvideo-0.2.17-macos-x86_64.tar.gz"
      sha256 "1120037f1f18547db45ac60b3d35bd3e24815c460847e102ca2e0b621896c53f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.17/inspectvideo-0.2.17-linux-arm64.tar.gz"
      sha256 "b2c88215de372f037e2e3980a7ede5c7bb0c11b849783d33d63a9a63264f64c9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.17/inspectvideo-0.2.17-linux-x86_64.tar.gz"
      sha256 "a42f83e2d07ef229da015b54e9214beb1273d14761238d06dced7ec9838396df"
    end
  end

  def install
    bin.install "inspectvideo"
  end

  def caveats
    <<~EOS
      inspectvideo downloads no model weights: each must be in the Hugging
      Face cache before a Video is processed, fetched once (~11GB) with
      `hf download`. Get the Hugging Face CLI, then run
        brew install hf
        inspectvideo doctor
      doctor names the exact `hf download <repo> <file>` line of every
      model that is missing.
    EOS
  end

  test do
    assert_equal "inspectvideo #{version}", shell_output("#{bin}/inspectvideo --version").strip
  end
end
