class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.0/earnie_0.16.0_darwin_arm64.tar.gz"
      sha256 "e3fbeaf273d1ed11eba853b77e47b9392adead97328a792c81e172731fec0b29"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.0/earnie_0.16.0_darwin_amd64.tar.gz"
      sha256 "da868688cafec67478899288b90fe7b01c3a912bcd8cd387ccd94685234460e4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.0/earnie_0.16.0_linux_arm64.tar.gz"
      sha256 "7c32f8d13598b0292afbc8d5badc7cc7626fcfcfa1435536752c23ebe5e70a98"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.16.0/earnie_0.16.0_linux_amd64.tar.gz"
      sha256 "4766e93114b891d6c7f9b5d2a25331029b3e8dc301638c648ae50cbded73c41e"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
