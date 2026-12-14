class Inspectvideo < Formula
  # audience: agent
  desc "Turns an online video into speech and on-screen text a model can answer from"
  homepage "https://github.com/sunfmin/inspectvideo"
  version "0.2.10"

  depends_on "ffmpeg"
  depends_on "llama.cpp"
  depends_on "whisper-cpp"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.10/inspectvideo-0.2.10-macos-arm64.tar.gz"
      sha256 "0e1e2baa6a89ab35dc461d2924a08df19b4757b0addc53ef5e64fc9dc968d240"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.10/inspectvideo-0.2.10-macos-x86_64.tar.gz"
      sha256 "a435a078b433af52b3fc791c229436eb035d22114f2c4bf6dfd6db46d89a81cb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.10/inspectvideo-0.2.10-linux-arm64.tar.gz"
      sha256 "9cfa12b6a85e656b7bd7c78b4c3a2a4a7bcb11e9e8f18a41130dbbd637203534"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.10/inspectvideo-0.2.10-linux-x86_64.tar.gz"
      sha256 "751d8fc86ac0a4798e00e84f91192907d3075492fb7c9da313db5198105f7f90"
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
