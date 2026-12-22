class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.5/earnie_0.16.5_darwin_arm64.tar.gz"
      sha256 "4eef13bdfecd7cdc5956e177c5cc6d27b05a7e5c8ffc4137181c0b0ff00aedc0"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.5/earnie_0.16.5_darwin_amd64.tar.gz"
      sha256 "9b819577c8555877e70da8370df0bbf7573fc42f9c502d317d518cedc309f553"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.5/earnie_0.16.5_linux_arm64.tar.gz"
      sha256 "51ba7b3e1ebb9aba070a8af84659293928bc61d238041da099de6e32368fa789"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.5/earnie_0.16.5_linux_amd64.tar.gz"
      sha256 "f53452411cd03d5188a8badd8cbfdb9cf0675e7840db35215a7a8d28b86c2389"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
