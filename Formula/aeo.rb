class Aeo < Formula
  desc "GEO CLI for AI search engine visibility"
  homepage "https://github.com/aeolo-ai/aeo"
  version "2.3.50"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aeolo-ai/aeo/releases/download/v2.3.50/aeo_darwin_arm64.tar.gz"
      sha256 "2c567760f10046549051ba54ff4a991a599a90f611b3be884a4ec06ccead9ce9"
    else
      url "https://github.com/aeolo-ai/aeo/releases/download/v2.3.50/aeo_darwin_amd64.tar.gz"
      sha256 "ffbd8707099334b805f55de9f161390a54f8913e36c479eea952c5acfbcb6719"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aeolo-ai/aeo/releases/download/v2.3.50/aeo_linux_arm64.tar.gz"
      sha256 "5c1f86b40b5b577066a2f66219860f54e88230baf3da9638729ed36aa18ff0e2"
    else
      url "https://github.com/aeolo-ai/aeo/releases/download/v2.3.50/aeo_linux_amd64.tar.gz"
      sha256 "ed353756e1f7cda08fb3134b9b2c86580ef49cd4971a6f997b2529ca0c98e2b3"
    end
  end

  def install
    bin.install "aeo"
  end

  test do
    assert_match "aeo", shell_output("#{bin}/aeo --version")
  end
end
