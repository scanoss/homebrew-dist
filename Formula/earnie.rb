class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.4/earnie_0.19.4_darwin_arm64.tar.gz"
      sha256 "c1b4fae3b28a52c1f7992c08549686f8bff9b6dce8d01f49805831f257e431dc"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.4/earnie_0.19.4_darwin_amd64.tar.gz"
      sha256 "04ed67ba0d62230267c57da88ca68de3d9a7e0b43d492744f1cf12d3db41abdf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.4/earnie_0.19.4_linux_arm64.tar.gz"
      sha256 "f2cf761d17bf32d8288f0c3cd68fa7d0221c3ffede4023ded4a1a7711fefb790"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.4/earnie_0.19.4_linux_amd64.tar.gz"
      sha256 "68f73dd9f6c5641a1ff39ccb78968f1947855a59409f61e22778397309fe4d4f"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
