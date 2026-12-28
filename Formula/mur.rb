class Mur < Formula
  desc "Invisible continuous learning system for AI coding assistants"
  homepage "https://github.com/mur-run/mur"
  license "MIT"
  version "2.116.4"

  on_macos do
    on_arm do
      url "https://github.com/mur-run/mur/releases/download/v2.116.4/mur-aarch64-apple-darwin.tar.gz"
      sha256 "ef050ea9430943b57cdc66914eee23fc480117ab7ff7b5f96927b81ff2226996"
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
