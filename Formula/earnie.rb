class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.25.0/earnie_0.25.0_darwin_arm64.tar.gz"
      sha256 "2ea7e2cd66fbb5b2f07622218a9ab2289bb82b6c8f94aec85249dbce8b3c826f"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.25.0/earnie_0.25.0_darwin_amd64.tar.gz"
      sha256 "bf3e1fbf5df4f1494c1dd8739f601ac08008a51c5e61480f39036cd062961441"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.25.0/earnie_0.25.0_linux_arm64.tar.gz"
      sha256 "82d0bc956e3b177d2c71e9bd9a738cb0f049b9b239ad1343f55c21b2a16ee7f7"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.25.0/earnie_0.25.0_linux_amd64.tar.gz"
      sha256 "0d75f879a0b8cfcb75566f42fad7d7674d736bd7aa62492076dfe45f0dff1f52"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
