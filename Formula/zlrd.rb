class Zlrd < Formula
  desc "Fast log viewer: tail/grep alternative with filtering and coloring"
  homepage "https://github.com/alaleks/zlrd"
  version "1.3.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.5/zlrd-aarch64-macos.tar.gz"
      sha256 "e89ff5fedb18ccfe15706e678d72cff943972dc1eee6ede92ca2e7e9b95ee63e"
    end
    on_intel do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.5/zlrd-x86_64-macos.tar.gz"
      sha256 "1b18ef58dde321bbc0cfb4e14a7e280cfbec6f1cee176bed8756cc45d7ff5737"
    end
  end

  def install
    bin.install "zlrd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zlrd --version")
  end
end
