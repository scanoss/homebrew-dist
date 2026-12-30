class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.30.1/earnie_0.30.1_darwin_arm64.tar.gz"
      sha256 "f72fc17d38f322f888c274a271a68fd276b323720194cf19ece64bbd8bb88314"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.30.1/earnie_0.30.1_darwin_amd64.tar.gz"
      sha256 "fbc0cc8d0b6a85deeac748b86ad6a76ce9ce1ac8162066aeb73361b9a6778ccd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.30.1/earnie_0.30.1_linux_arm64.tar.gz"
      sha256 "8b3237336e7ae3921c7560fbf023637225e47cced476a52f721d04831968c144"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.30.1/earnie_0.30.1_linux_amd64.tar.gz"
      sha256 "4ebb51cdffaeeadf4ffa565da9acf90e83bd0019d3939bc350e06d894fa55715"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
