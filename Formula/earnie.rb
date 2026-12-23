class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.17.0/earnie_0.17.0_darwin_arm64.tar.gz"
      sha256 "d23aa26a6291d0aa2373a45264b459b719bc151c481ab5046face2b4b3becc18"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.17.0/earnie_0.17.0_darwin_amd64.tar.gz"
      sha256 "cd0f2a107a9d11821c26576a2a4adf8a15666669bc0ccbf77813ffb72e3f4c5e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.17.0/earnie_0.17.0_linux_arm64.tar.gz"
      sha256 "af7420667c70c4d3f232278f863f04e980f810343bf9ba048c9b3cc2ca1e6528"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.17.0/earnie_0.17.0_linux_amd64.tar.gz"
      sha256 "b5351800383b114f05628896706c42f657dfafc647f74e15b914ebe014a15fa8"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
