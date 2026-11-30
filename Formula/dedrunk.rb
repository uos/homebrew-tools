# Maintainer: stelzo <stelzo@steado.de>
# Template file — CI replaces 0.2.2 and bdfcf75a3c7548f5c820fc6c6f9b46f2124aee115bceb6ead259281c095c4520
# before publishing to the tap.
class Dedrunk < Formula
  desc "Camera and IMU intrinsics and Lidar, camera and IMU extrinsics, with a GUI"
  homepage "https://codeberg.org/stelzo/dedrunk"
  version "0.2.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://ppa.steado.tech/bin/dedrunk-#{version}-macos-arm64.tar.gz"
      sha256 "bdfcf75a3c7548f5c820fc6c6f9b46f2124aee115bceb6ead259281c095c4520"
    end
  end

  def install
    chmod 0755, "dedrunk"
    bin.install "dedrunk"

    generate_completions_from_executable(bin/"dedrunk", "completions")
  end

  test do
    system "#{bin}/dedrunk", "--version"
  end
end
