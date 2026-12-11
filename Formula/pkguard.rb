class Pkguard < Formula
  desc "Scan package-manager settings and advisories across a folder of repos"
  homepage "https://pkguard.dev"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jackmcpickle/pkguard/releases/download/v1.3.0/pkguard-darwin-arm64"
      sha256 "f82fe064d2703607078ba1516d0e03273a15fa106556475e6e0c7012fd09dec3"
    end
    on_intel do
      url "https://github.com/jackmcpickle/pkguard/releases/download/v1.3.0/pkguard-darwin-x64"
      sha256 "9736b51ed97d7c6c190e4b4cf7eb5f575a1d16ecd9933d5edc0b715b2b9beb3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jackmcpickle/pkguard/releases/download/v1.3.0/pkguard-linux-arm64"
      sha256 "6a7096e2fc5cca8a53464781cda8d64e034e3db4c6d77da28cd3b474a5b74894"
    end
    on_intel do
      url "https://github.com/jackmcpickle/pkguard/releases/download/v1.3.0/pkguard-linux-x64"
      sha256 "2928e4ddef3c48a4998f63a52fdcf80b209018f484c790033d7c2564b337e66f"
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
