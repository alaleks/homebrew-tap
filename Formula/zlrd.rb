class Zlrd < Formula
  desc "Fast log viewer: tail/grep alternative with filtering and coloring"
  homepage "https://github.com/alaleks/zlrd"
  version "1.3.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.6/zlrd-aarch64-macos.tar.gz"
      sha256 "43b90d12d5ffb73f1898b0e673b2be2cc4fc45f20be32105081d06219788cfe5"
    end
    on_intel do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.6/zlrd-x86_64-macos.tar.gz"
      sha256 "57012d0da0ca2779bb0469b9640e2ea09ff120936515b80c886916a8ee3fc502"
    end
  end

  def install
    bin.install "zlrd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zlrd --version")
  end
end
