# Maintainer: stelzo <stelzo@steado.de>
# Template file — CI replaces 0.6.1 and 0632b26d08c259f1b88e3065a9c3051bd4215ed41710ae4b55129e3f46603fcd
# before publishing to the tap.
class Marina < Formula
  desc "A dataset manager for robotics to organize, share, and discover datasets and metadata across storage backends."
  homepage "https://codeberg.org/stelzo/marina"
  version "0.5.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://ppa.steado.tech/bin/marina-#{version}-macos-arm64.tar.gz"
      sha256 "0632b26d08c259f1b88e3065a9c3051bd4215ed41710ae4b55129e3f46603fcd"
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
