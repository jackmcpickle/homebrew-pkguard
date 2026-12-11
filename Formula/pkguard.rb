class Pkguard < Formula
  desc "Scan package-manager settings and advisories across a folder of repos"
  homepage "https://pkguard.dev"
  version "1.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jackmcpickle/pkguard/releases/download/v1.3.1/pkguard-darwin-arm64"
      sha256 "eb71780c358e3c45156aba84960dc47bfe927cd6dfe133f98b3d167a953dd4dd"
    end
    on_intel do
      url "https://github.com/jackmcpickle/pkguard/releases/download/v1.3.1/pkguard-darwin-x64"
      sha256 "3c2ece65d8b293ced752ba9c1861d76c00659a959451291feb2007196e053470"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jackmcpickle/pkguard/releases/download/v1.3.1/pkguard-linux-arm64"
      sha256 "45b22f3c34afb46112c20a24a9e79c6a7faa34dc38533d3ccd662a7652589fa7"
    end
    on_intel do
      url "https://github.com/jackmcpickle/pkguard/releases/download/v1.3.1/pkguard-linux-x64"
      sha256 "5e0272a32f4abef64b4cf45c61ec6091c83f0264b153e28bfc971c2bedae9d18"
    end
  end

  def install
    binary = Dir["pkguard-*"].first
    odie "pkguard binary missing" if binary.nil?

    chmod 0755, binary
    bin.install binary => "pkguard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pkguard --version")
  end
end
