# Written by tools/homebrew.py in PiGit's repository for each release.
class Pigit < Formula
  desc "Agentic development environment built on Git"
  homepage "https://pigit.dev/"
  version "0.3.0-eap.1"
  license :cannot_represent

  on_linux do
    on_intel do
      url "https://pigit.dev/download/v0.3.0-eap.1/pigit-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d3a60fbc3f05cc383e83b58ce5f4c678c43c1d018d44b43acbf447a349eb4189"
    end
  end

  def install
    bin.install "pigit"
    (share/"applications").install "pigit.desktop" if File.exist?("pigit.desktop")
    [16, 32, 48, 64, 128, 256, 512].each do |size|
      icon = "pigit-#{size}.png"
      next unless File.exist?(icon)

      (share/"icons/hicolor/#{size}x#{size}/apps").install icon => "pigit.png"
    end
  end

  def caveats
    <<~EOS
      PiGit 0.3.0-eap.1 is an early access build. It stops opening on 2027-02-04;
      `brew upgrade pigit` installs the next one.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pigit --version")
  end
end
