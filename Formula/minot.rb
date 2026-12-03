# Maintainer: stelzo <stelzo@steado.de>
# Template file. CI fills in the version and one checksum per downloaded file before publishing to the tap.
class Minot < Formula
  desc "A versatile toolset for debugging and verifying stateful robot perception software"
  homepage "https://minot.steado.tech"
  version "0.17.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://codeberg.org/stelzo/minot/releases/download/v0.17.0/minot-aarch64-apple-darwin"
      sha256 "f01047db8cf52678188e005e5388a648a7f825cb841b0f650d0424d3040a421f"

      resource "librat.a" do
        url "https://codeberg.org/stelzo/minot/releases/download/v0.17.0/librat-aarch64-apple-darwin.a"
        sha256 "d87bc2c391820be59a06e4d054d6b5a628a811614f49fd3b6670a5339929d359"
      end

      resource "librat.dylib" do
        url "https://codeberg.org/stelzo/minot/releases/download/v0.17.0/librat-aarch64-apple-darwin.dylib"
        sha256 "9e896f31e28336ca6984ad8346a674c1836bbad6505c91468518ff0d3886a93f"
      end
    end
  end

  resource "rat.h" do
    url "https://codeberg.org/stelzo/minot/releases/download/v0.17.0/rat.h"
    sha256 "388bbf73819fe6ff37b196484746f216482cdb898dc1223cc8a548530c29b2f7"
  end

  resource "librat.pc" do
    url "https://codeberg.org/stelzo/minot/releases/download/v0.17.0/librat.pc"
    sha256 "7285504d682381881e0bc69eacf6286015fe95c7413d653bbd46152e4bfbbd68"
  end

  resource "libratConfig.cmake" do
    url "https://codeberg.org/stelzo/minot/releases/download/v0.17.0/libratConfig.cmake"
    sha256 "132973d6004836e50ada918452a8bed9096fa0b7955f969c70126a3b65b46887"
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
