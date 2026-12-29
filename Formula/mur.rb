class Mur < Formula
  desc "Invisible continuous learning system for AI coding assistants"
  homepage "https://github.com/mur-run/mur"
  license "MIT"
  version "2.116.6"

  on_macos do
    on_arm do
      url "https://github.com/mur-run/mur/releases/download/v2.116.6/mur-aarch64-apple-darwin.tar.gz"
      sha256 "2247a6fc1270aecd13c983a146b08408b0f0a2e337431b91da2e07d9d169cfbb"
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
