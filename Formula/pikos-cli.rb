class PikosCli < Formula
  desc "Headless access to your local Pikos workspace"
  homepage "https://pikos.app/"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/pikos-app/pikos/releases/download/v0.6.0/pikos-cli-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "468eb8b37e5d0ce46569842069b9ebd2bf32b510980e129d868abd03a34361e3"
    end
    on_intel do
      url "https://github.com/pikos-app/pikos/releases/download/v0.6.0/pikos-cli-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "386ea72cf3cc33743029690fc009a9e0ff315d709d183766e1cb477ceb6b6ebe"
    end
  end

  # Nested inside `on_intel` rather than sitting directly in `on_linux`, which
  # current Homebrew refuses to parse. Only x86_64 is published.
  on_linux do
    on_intel do
      url "https://github.com/pikos-app/pikos/releases/download/v0.6.0/pikos-cli-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2993fea06274b50ceae51968b8d12a365f248f53508637f639e25adffbc314d7"
    end
  end

  def install
    bin.install "bin/pikos"
    doc.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pikos --version")
    # No workspace in the sandbox, so the failure is the expected one and the
    # exit code is the contract.
    output = shell_output("#{bin}/pikos --db #{testpath}/missing.db today 2>&1", 5)
    assert_match "No Pikos workspace found", output
  end
end
