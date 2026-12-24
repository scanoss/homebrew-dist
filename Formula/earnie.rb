class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.5/earnie_0.19.5_darwin_arm64.tar.gz"
      sha256 "146f36395cdf1fe43dfe5019e4d74bafa99e36d78a9e327e6c84b011222fc8aa"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.5/earnie_0.19.5_darwin_amd64.tar.gz"
      sha256 "4a9c818c6911d5c07e0345c357c54829aaf242ba2d439dfabaf9ee6c8ffadfe9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.5/earnie_0.19.5_linux_arm64.tar.gz"
      sha256 "ad13372c16c3484dc49ef1bca53f854f656245772b17f40c6f43bc5b4797f9f8"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.5/earnie_0.19.5_linux_amd64.tar.gz"
      sha256 "631b8ac60f5e9fadd5de4f47ff79bedeb41455f517bf016ff9ede38001063aef"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
