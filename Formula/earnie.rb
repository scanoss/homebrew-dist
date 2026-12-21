class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.1/earnie_0.16.1_darwin_arm64.tar.gz"
      sha256 "92451b780886ed56869ecadea4e95621721088565e2e262864400264c81a296d"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.1/earnie_0.16.1_darwin_amd64.tar.gz"
      sha256 "f1febcedd860bcb38e5437b36ada023b4e541b88c6d6f93b2ab682445d2a706b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.1/earnie_0.16.1_linux_arm64.tar.gz"
      sha256 "ac169c23e4b9928c183fed5e479a92e18519e00aca6e5ea08814da19e075ff41"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.1/earnie_0.16.1_linux_amd64.tar.gz"
      sha256 "4cfcbba91235be1953f72d6cb0fd6e66f760c8ec98766398d6d6f78bc792663c"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
