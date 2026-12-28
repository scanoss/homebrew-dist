class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.21.0/earnie_0.21.0_darwin_arm64.tar.gz"
      sha256 "e361c8bccd239436cd0f3464843069bfc0bf97ef289b9560dd77650676166b21"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.21.0/earnie_0.21.0_darwin_amd64.tar.gz"
      sha256 "9c9d8eed79d97eb038e8d284a6449e3dd78d901946c58d430da033c07aaf173b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.21.0/earnie_0.21.0_linux_arm64.tar.gz"
      sha256 "31c05e516e991f9813b134de7e68ae1767ea7bd134ab3d0a7429ed5ae3188fce"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.21.0/earnie_0.21.0_linux_amd64.tar.gz"
      sha256 "ffadfcec9d3bc5fe05dd46beede3484f42cec7fbce30847efa5a7ffb9fa8b4ce"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
