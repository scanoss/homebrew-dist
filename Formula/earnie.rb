class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.28.1/earnie_0.28.1_darwin_arm64.tar.gz"
      sha256 "be9e2c31d3db422284d00ac6002df1c2c4fc1981ce56bde95874d4e9f80e6a03"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.28.1/earnie_0.28.1_darwin_amd64.tar.gz"
      sha256 "dc708ec59919789036d5a29d5af48bf002e6da72bd5d5a71bcc053a600bd831c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.28.1/earnie_0.28.1_linux_arm64.tar.gz"
      sha256 "c771e3222027734b5e2e864b990ce33ff97e17f573b161c935bfe991e20296c9"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.28.1/earnie_0.28.1_linux_amd64.tar.gz"
      sha256 "f78c336545d5d1221baf3df01e0731b00805d72d35a563cf8d395247ba1469d4"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
