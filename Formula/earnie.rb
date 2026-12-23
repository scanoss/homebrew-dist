class Earnie < Formula
  desc "Customer CLI for the Earnie software governance platform"
  homepage "https://github.com/scanoss/earnie-cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.0/earnie_0.19.0_darwin_arm64.tar.gz"
      sha256 "2bc3d8999f91b1965ca39688d63256cb9874635703c7d4f2413f5a7be23f53ff"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.0/earnie_0.19.0_darwin_amd64.tar.gz"
      sha256 "c38e445afceaff9e5196dd534366a71ce3be546e6e3cac29397732d61c181308"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.0/earnie_0.19.0_linux_arm64.tar.gz"
      sha256 "3976a17da0dcddd8342fd978f1a8d303f72852636b9e328bda970949c93c1a9d"
    else
      url "https://github.com/scanoss/earnie-cli/releases/download/v0.19.0/earnie_0.19.0_linux_amd64.tar.gz"
      sha256 "98d5b8f7dfab65e9fe383d3778d0c663873a975d848fd65c78a85b775782fb21"
    end
  end

  def install
    bin.install "earnie"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earnie --no-update-check version")
  end
end
