# Maintainer: stelzo <stelzo@steado.de>
# Template file — CI replaces 0.7.0 and 4672f55eae665d8c7b39f9d24c228b452da18abfa3c4d7b4372011eda3a550d7
# before publishing to the tap.
class Marina < Formula
  desc "A dataset manager for robotics to organize, share, and discover datasets and metadata across storage backends."
  homepage "https://codeberg.org/stelzo/marina"
  version "0.5.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://ppa.steado.tech/bin/marina-#{version}-macos-arm64.tar.gz"
      sha256 "4672f55eae665d8c7b39f9d24c228b452da18abfa3c4d7b4372011eda3a550d7"
    end
  end

  def install
    chmod 0755, "marina"
    bin.install "marina"

    generate_completions_from_executable(bin/"marina", "completions")
  end

  test do
    system "#{bin}/marina", "--version"
  end
end
