class Mur < Formula
  desc "Invisible continuous learning system for AI coding assistants"
  homepage "https://github.com/mur-run/mur"
  license "MIT"
  version "2.106.0"

  on_macos do
    on_arm do
      url "https://github.com/mur-run/mur/releases/download/v2.106.0/mur-aarch64-apple-darwin.tar.gz"
      sha256 "727d999bf93a99b8ca0218cb403082432cd53d02e4a74ee8453f093e792ef305"
    end
  end

  def install
    # The preceding workflow step verifies this archive against the
    # canonical manifest before updating the formula.
    bin.install Dir["*"]
    bin.install_symlink "mur" => "murmur"
  end

  test do
    assert_match "mur 2", shell_output("#{bin}/mur --version")
  end
end
