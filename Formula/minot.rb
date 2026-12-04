# Maintainer: stelzo <stelzo@steado.de>
# Template file. CI fills in the version and one checksum per downloaded file before publishing to the tap.
class Minot < Formula
  desc "A versatile toolset for debugging and verifying stateful robot perception software"
  homepage "https://minot.steado.tech"
  version "0.17.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://codeberg.org/stelzo/minot/releases/download/v0.17.1/minot-aarch64-apple-darwin"
      sha256 "117a2394c0e1dc3eac60d3f7ba868ce4bd0e3eb8a7449b772bf2a4345c33f920"

      resource "librat.a" do
        url "https://codeberg.org/stelzo/minot/releases/download/v0.17.1/librat-aarch64-apple-darwin.a"
        sha256 "a492a483ed8d39fbefdd87abef80a5694c1f48acdadde03f1657c905c790632e"
      end

      resource "librat.dylib" do
        url "https://codeberg.org/stelzo/minot/releases/download/v0.17.1/librat-aarch64-apple-darwin.dylib"
        sha256 "01e1f32a11bace054cb53dc94f6c965081492050efecb0bf3525d36f838e6340"
      end
    end
  end

  resource "rat.h" do
    url "https://codeberg.org/stelzo/minot/releases/download/v0.17.1/rat.h"
    sha256 "388bbf73819fe6ff37b196484746f216482cdb898dc1223cc8a548530c29b2f7"
  end

  resource "librat.pc" do
    url "https://codeberg.org/stelzo/minot/releases/download/v0.17.1/librat.pc"
    sha256 "7285504d682381881e0bc69eacf6286015fe95c7413d653bbd46152e4bfbbd68"
  end

  resource "libratConfig.cmake" do
    url "https://codeberg.org/stelzo/minot/releases/download/v0.17.1/libratConfig.cmake"
    sha256 "2df0a342543a674883fd8e8200c5fb72bf3cc1c1f1e5504437767d65f4e36c10"
  end

  def install
    bin.install "minot-aarch64-apple-darwin" => "minot"

    resource("librat.a").stage { lib.install "librat-aarch64-apple-darwin.a" => "librat.a" }
    resource("librat.dylib").stage { lib.install "librat-aarch64-apple-darwin.dylib" => "librat.dylib" }
    resource("rat.h").stage { (include/"rat").install "rat.h" }
    resource("librat.pc").stage do
      inreplace "librat.pc", "prefix=/usr", "prefix=#{prefix}"
      (lib/"pkgconfig").install "librat.pc"
    end
    resource("libratConfig.cmake").stage { (lib/"cmake/minot").install "libratConfig.cmake" }

    # Fix install name for dylib to use @rpath
    system "install_name_tool", "-id", "@rpath/librat.dylib", lib/"librat.dylib"

    generate_completions_from_executable(bin/"minot", "completions")
  end

  test do
    system "#{bin}/minot", "--version"
    system "#{bin}/minot", "coord", "--help"
  end
end
