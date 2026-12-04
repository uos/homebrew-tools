# Maintainer: stelzo <stelzo@steado.de>
# Template file — CI replaces 0.2.3 and 9d96251ec861ca50fa60ed758ab2d9a6350de22520c2f57ab85d75aeddc50fac
# before publishing to the tap.
class Dedrunk < Formula
  desc "Camera and IMU intrinsics and Lidar, camera and IMU extrinsics, with a GUI"
  homepage "https://codeberg.org/stelzo/dedrunk"
  version "0.2.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://ppa.steado.tech/bin/dedrunk-#{version}-macos-arm64.tar.gz"
      sha256 "9d96251ec861ca50fa60ed758ab2d9a6350de22520c2f57ab85d75aeddc50fac"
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
