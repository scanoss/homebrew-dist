class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.20.1/earnie_0.20.1_darwin_arm64.tar.gz"
      sha256 "e44c7a07fb07e3fe445c1bdbb26b20574bc01abce74e276074740a1621275edd"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.20.1/earnie_0.20.1_darwin_amd64.tar.gz"
      sha256 "55dc4030927676e6b81fffeeeb8ba1e1213a691b10fef9c471289ac0a022a98f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.20.1/earnie_0.20.1_linux_arm64.tar.gz"
      sha256 "5081de5bb1c0bacf908ed26cace0e5e08aa6e792bde83337db1f3a571235b8f3"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.20.1/earnie_0.20.1_linux_amd64.tar.gz"
      sha256 "ee462934abe38805f63434e55bbae13f5fde9cd2838688a754acb9c9449e91bc"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
