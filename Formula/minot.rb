# Maintainer: stelzo <stelzo@steado.de>
# Template file. CI fills in the version and one checksum per downloaded file before publishing to the tap.
class Minot < Formula
  desc "A versatile toolset for debugging and verifying stateful robot perception software"
  homepage "https://minot.steado.tech"
  version "0.16.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://codeberg.org/stelzo/minot/releases/download/v0.16.1/minot-aarch64-apple-darwin"
      sha256 "ff130d9ba074573daed103bbe4355b7aad45bee8f7fb74b724edf1dfc1bb9fd9"

      resource "librat.a" do
        url "https://codeberg.org/stelzo/minot/releases/download/v0.16.1/librat-aarch64-apple-darwin.a"
        sha256 "6d0f98b28f948570b350740547e6963572a84dd4f108f8dfd4bec313ec1ebe70"
      end

      resource "librat.dylib" do
        url "https://codeberg.org/stelzo/minot/releases/download/v0.16.1/librat-aarch64-apple-darwin.dylib"
        sha256 "7d1262c71a7e48893fbd088f6758b8260c93519e93b18a10fd51c5293d7c8b9b"
      end
    end
  end

  resource "rat.h" do
    url "https://codeberg.org/stelzo/minot/releases/download/v0.16.1/rat.h"
    sha256 "388bbf73819fe6ff37b196484746f216482cdb898dc1223cc8a548530c29b2f7"
  end

  resource "librat.pc" do
    url "https://codeberg.org/stelzo/minot/releases/download/v0.16.1/librat.pc"
    sha256 "7285504d682381881e0bc69eacf6286015fe95c7413d653bbd46152e4bfbbd68"
  end

  resource "libratConfig.cmake" do
    url "https://codeberg.org/stelzo/minot/releases/download/v0.16.1/libratConfig.cmake"
    sha256 "de8e8a0a28b9d753d9cd006fe05c802a9159686ea37af1a423359818d1e29fac"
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
