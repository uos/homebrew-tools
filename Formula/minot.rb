# Maintainer: stelzo <stelzo@steado.de>
# Template file. CI fills in the version and one checksum per downloaded file before publishing to the tap.
class Minot < Formula
  desc "A versatile toolset for debugging and verifying stateful robot perception software"
  homepage "https://minot.steado.tech"
  version "0.16.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://codeberg.org/stelzo/minot/releases/download/v0.16.0/minot-aarch64-apple-darwin"
      sha256 "0fa7196eab0a67cdfefc4023815cdb8df582a5c5196ac98459f1ee078e3f24d0"

      resource "librat.a" do
        url "https://codeberg.org/stelzo/minot/releases/download/v0.16.0/librat-aarch64-apple-darwin.a"
        sha256 "51ee940afb24fe9ca862b453419169806b3edae773472025ee72a9dcf062a79a"
      end

      resource "librat.dylib" do
        url "https://codeberg.org/stelzo/minot/releases/download/v0.16.0/librat-aarch64-apple-darwin.dylib"
        sha256 "6245643f2e3a212ac57d01a57fd66568ccebf3ee293d5a7176d6d29feb1cffc5"
      end
    end
  end

  resource "rat.h" do
    url "https://codeberg.org/stelzo/minot/releases/download/v0.16.0/rat.h"
    sha256 "388bbf73819fe6ff37b196484746f216482cdb898dc1223cc8a548530c29b2f7"
  end

  resource "librat.pc" do
    url "https://codeberg.org/stelzo/minot/releases/download/v0.16.0/librat.pc"
    sha256 "7285504d682381881e0bc69eacf6286015fe95c7413d653bbd46152e4bfbbd68"
  end

  resource "libratConfig.cmake" do
    url "https://codeberg.org/stelzo/minot/releases/download/v0.16.0/libratConfig.cmake"
    sha256 "9f181c5c1592b654084f47d6232a1c49a3e5661131f2ad209045f703f215e029"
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
