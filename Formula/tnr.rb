# typed: false
# frozen_string_literal: true
class Tnr < Formula
  desc "Thunder Compute CLI"
  homepage "https://github.com/Thunder-Compute/thunder-cli"
  version "2.4.0"
  license "MIT"
  depends_on :macos

  if Hardware::CPU.intel?
    url "https://github.com/Thunder-Compute/thunder-cli/releases/download/v2.4.0/tnr_2.4.0_darwin_amd64.tar.gz"
    sha256 "b7fd8ac635196c717630945445bc7a9f60e638f61a84f5fe4b04d209d0b7ed48"

    def install
      bin.install "tnr"
    end
  end
  if Hardware::CPU.arm?
    url "https://github.com/Thunder-Compute/thunder-cli/releases/download/v2.4.0/tnr_2.4.0_darwin_arm64.tar.gz"
    sha256 "e9e3763207879cdb5c657ee5bfc4c96dacc32c25fce91760d5722c2a15560161"

    def install
      bin.install "tnr"
    end
  end

  test do
    system "#{bin}/tnr", "--version"
  end
end
