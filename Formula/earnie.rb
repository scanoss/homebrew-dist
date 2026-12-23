class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.1/earnie_0.19.1_darwin_arm64.tar.gz"
      sha256 "fb17b8502069bd90704329ed744b152b847aa7592ba823310617227f94e720ab"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.1/earnie_0.19.1_darwin_amd64.tar.gz"
      sha256 "e797904dac2d3a00ac4d20607102252729d0dea5bdece46257e629f2fc4d1c5d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.1/earnie_0.19.1_linux_arm64.tar.gz"
      sha256 "58198cc77e66b88ce2fa3b41a18fef580d2e41c2ea21a21cf16f0808817978c0"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.1/earnie_0.19.1_linux_amd64.tar.gz"
      sha256 "4cc17b6c7e103f82462f1e902d6532d93a795bd00168cfaddda4dd153ed8aa88"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
