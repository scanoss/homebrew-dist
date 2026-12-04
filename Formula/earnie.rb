class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.13.1/earnie_0.13.1_darwin_arm64.tar.gz"
      sha256 "57159bc7fecca65e5b3c3686a882f1e045823464e7f220b1e3fcb4cde016d2d6"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.13.1/earnie_0.13.1_darwin_amd64.tar.gz"
      sha256 "58d1ed63ab360686f8e33dfd11a728a1d031b9fefff9a521abf498956194a8b0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.13.1/earnie_0.13.1_linux_arm64.tar.gz"
      sha256 "614bb89458b7622fa679485273a5cf7194bb980893e5f19de6d4540145e5bb9d"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.13.1/earnie_0.13.1_linux_amd64.tar.gz"
      sha256 "a81b1cfd9908d83885510c76627317b1ed678f1461880acfc1ddb68346b3529d"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
