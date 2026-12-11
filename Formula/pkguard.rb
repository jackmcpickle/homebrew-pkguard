class Pkguard < Formula
  desc "Scan package-manager settings and advisories across a folder of repos"
  homepage "https://pkguard.dev"
  version "1.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jackmcpickle/pkguard/releases/download/v1.3.2/pkguard-darwin-arm64"
      sha256 "dc75306c543b5de42659c0b48a4b8e8bbfc17de5b342570ba4cd30f3a71486a6"
    end
    on_intel do
      url "https://github.com/jackmcpickle/pkguard/releases/download/v1.3.2/pkguard-darwin-x64"
      sha256 "157aa4cec897044844dffaf8f57709203d7e20a556ba9671a822ca76f4843ebe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jackmcpickle/pkguard/releases/download/v1.3.2/pkguard-linux-arm64"
      sha256 "86e3aa5a9b6750354865ab6b8830d5761134afa0a5fdeea33ff0875ea76afa0a"
    end
    on_intel do
      url "https://github.com/jackmcpickle/pkguard/releases/download/v1.3.2/pkguard-linux-x64"
      sha256 "bd72b8664c35cce8619b07de9ea91151d5c11afe92b72aaa3de61a3988ffa40f"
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
