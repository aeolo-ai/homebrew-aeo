class Aeo < Formula
  desc "GEO CLI for AI search engine visibility"
  homepage "https://github.com/aeolo-ai/aeo"
  version "3.0.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aeolo-ai/aeo/releases/download/v3.0.2/aeo_darwin_arm64.tar.gz"
      sha256 "fc46148adb7d5e79c8dfa694721a92cedd3d7260188b3021f916e001bc0e0e3b"
    else
      url "https://github.com/aeolo-ai/aeo/releases/download/v3.0.2/aeo_darwin_amd64.tar.gz"
      sha256 "213c0aef7b66f6ddb3cfeb6cfd91fc7b86d72726782ceec33913f553f7a47602"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aeolo-ai/aeo/releases/download/v3.0.2/aeo_linux_arm64.tar.gz"
      sha256 "b557237da4c3ce982933153b8c049277ffd3be47d8275c93def15c7272942526"
    else
      url "https://github.com/aeolo-ai/aeo/releases/download/v3.0.2/aeo_linux_amd64.tar.gz"
      sha256 "0fcb24a4c1e1b593e724ec8c86171da4aef8d1b6e7a3eba2d89f88e96c0924b3"
    end
  end

  def install
    bin.install "aeo"
  end

  test do
    assert_match "aeo", shell_output("#{bin}/aeo --version")
  end
end
