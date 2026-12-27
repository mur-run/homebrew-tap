class Mur < Formula
  desc "Invisible continuous learning system for AI coding assistants"
  homepage "https://github.com/mur-run/mur"
  license "MIT"
  version "2.116.1"

  on_macos do
    on_arm do
      url "https://github.com/mur-run/mur/releases/download/v2.116.1/mur-aarch64-apple-darwin.tar.gz"
      sha256 "906e919a5f91137813dafcf9ba24b4cd21ad72404eb5cc6fc3dfddd2843d9f95"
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
