class Zlrd < Formula
  desc "Fast log viewer: tail/grep alternative with filtering and coloring"
  homepage "https://github.com/alaleks/zlrd"
  version "1.3.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.10/zlrd-aarch64-macos.tar.gz"
      sha256 "102710c2a12824085434939c66dc91e3fcf4ec4dc74092b64a76663fc6d7941f"
    end
    on_intel do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.10/zlrd-x86_64-macos.tar.gz"
      sha256 "fd7f179f2207e7f17956b8669956318206924de52c00f850f2bc3e7a7e160acc"
    end
  end

  def install
    bin.install "zlrd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zlrd --version")
  end
end
