class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.22.0/earnie_0.22.0_darwin_arm64.tar.gz"
      sha256 "fdd9071cb1b3da55a110ec215706cc6ff87abff05bc4165db889fcf19e09ce7a"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.22.0/earnie_0.22.0_darwin_amd64.tar.gz"
      sha256 "4a6997f1ce5f116a8a22e96892ee5748fa683754e05d33d1f1a59f7ab5da2f41"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.22.0/earnie_0.22.0_linux_arm64.tar.gz"
      sha256 "71a2f06a4cd919921972c152d1473f42cce1778f64bc082d71aa01f9f183ad4a"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.22.0/earnie_0.22.0_linux_amd64.tar.gz"
      sha256 "cf699e9bce1ad1a7ff626a268ad1ac0c801ac774d565c6ced63ba1c2a4c00991"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
