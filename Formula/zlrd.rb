class Zlrd < Formula
  desc "Fast log viewer: tail/grep alternative with filtering and coloring"
  homepage "https://github.com/alaleks/zlrd"
  version "1.3.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.7/zlrd-aarch64-macos.tar.gz"
      sha256 "358b41f481d471b3d599a63adef7fe2388ec4db4d9920102e76239c144e35a19"
    end
    on_intel do
      url "https://github.com/alaleks/zlrd/releases/download/v1.3.7/zlrd-x86_64-macos.tar.gz"
      sha256 "32f925d06e0f4c5766cfa672aff43dbb9e892cd9c8d6a76760e9b2ccd5e77755"
    end
  end

  def install
    bin.install "zlrd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zlrd --version")
  end
end
