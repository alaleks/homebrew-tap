class Zlrd < Formula
  desc "Fast log viewer: tail/grep alternative with filtering and coloring"
  homepage "https://github.com/alaleks/zlrd"
  version "1.3.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.8/zlrd-aarch64-macos.tar.gz"
      sha256 "24a986e64a7f2e00835dbd510b9f4c361f97857939d13f6aba0cad0189a8c48a"
    end
    on_intel do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.8/zlrd-x86_64-macos.tar.gz"
      sha256 "99cbb893c75df93d4a3ba417221a675bea27b0f391bcc3c95c6262c1079a1c74"
    end
  end

  def install
    bin.install "zlrd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zlrd --version")
  end
end
