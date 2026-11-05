# typed: false
# frozen_string_literal: true
class Tnr < Formula
  desc "Thunder Compute CLI"
  homepage "https://github.com/Thunder-Compute/thunder-cli"
  version "2.3.0"
  license "MIT"
  depends_on :macos

  if Hardware::CPU.intel?
    url "https://github.com/Thunder-Compute/thunder-cli/releases/download/v2.3.0/tnr_2.3.0_darwin_amd64.tar.gz"
    sha256 "9458f8d8022102ec831613acb08cfda955d7f081157c5c2daa2c0bdd5184220c"

    def install
      bin.install "tnr"
    end
  end
  if Hardware::CPU.arm?
    url "https://github.com/Thunder-Compute/thunder-cli/releases/download/v2.3.0/tnr_2.3.0_darwin_arm64.tar.gz"
    sha256 "89a2dc556a90fedfc7e40b3e088d1335f57930acecaa74be6975cd97b2e724bc"

    def install
      bin.install "tnr"
    end
  end

  test do
    system "#{bin}/tnr", "--version"
  end
end
