class Mur < Formula
  desc "Invisible continuous learning system for AI coding assistants"
  homepage "https://github.com/mur-run/mur"
  license "MIT"
  version "2.116.7"

  on_macos do
    on_arm do
      url "https://github.com/mur-run/mur/releases/download/v2.116.7/mur-aarch64-apple-darwin.tar.gz"
      sha256 "8ffae472cfe55918d2ef693e173c9f8ecc3367c8cbf65fd9b2a3c5480ab95d19"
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
