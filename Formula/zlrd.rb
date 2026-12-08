class Zlrd < Formula
  desc "Fast log viewer: tail/grep alternative with filtering and coloring"
  homepage "https://github.com/alaleks/zlrd"
  version "1.3.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.9/zlrd-aarch64-macos.tar.gz"
      sha256 "0264563826b2df468034806ed12a3c996001130d06899dd48e5874d9af4ee2a8"
    end
    on_intel do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.9/zlrd-x86_64-macos.tar.gz"
      sha256 "20e4c466aedbbf25d28cac25820eeddef555ed1621da4eec85d9670e59762fc3"
    end
  end

  def install
    bin.install "zlrd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zlrd --version")
  end
end
