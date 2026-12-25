class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.8/earnie_0.19.8_darwin_arm64.tar.gz"
      sha256 "d3d0ac437de9da26e77d8be69674aea1763b058a3512102b92bb2761ef33b01d"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.8/earnie_0.19.8_darwin_amd64.tar.gz"
      sha256 "04c1ef63fe65c5d860481729512d8a373116939bc19959c44b7267dc5d74f4d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.8/earnie_0.19.8_linux_arm64.tar.gz"
      sha256 "3f4ba8b5097b9e7e3ac4d5a6b2f6f3fd98679653fdd2c40a51734308e2370bb2"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.8/earnie_0.19.8_linux_amd64.tar.gz"
      sha256 "99bf6e378886ff88c47d312e9a1ded2294c6499600446201a408b0aec2e361e5"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
