class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.17.1/earnie_0.17.1_darwin_arm64.tar.gz"
      sha256 "838316603732d5bf09c850bbbe850687ca594a3847e71ca93c3f7ea2b7c4947d"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.17.1/earnie_0.17.1_darwin_amd64.tar.gz"
      sha256 "4402017add4c7e78ce5e7511ecc7a657ab72702074843534bad116ffd8384ede"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.17.1/earnie_0.17.1_linux_arm64.tar.gz"
      sha256 "664482326b2c688d089d856afd7797df73cc88bb960f9bc1704e930e1c339cef"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.17.1/earnie_0.17.1_linux_amd64.tar.gz"
      sha256 "43cb5cf41301c85525587790ea067d4aeb811d84bb0470f27d600152fc562dd5"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
