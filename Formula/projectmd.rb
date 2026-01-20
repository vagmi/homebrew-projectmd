class Projectmd < Formula
  desc 'A project management tool for developers'
  homepage 'https://github.com/vagmi/projectmd'
  version '0.1.0' # This will be updated by the workflow

  if Hardware::CPU.arm?
    url "https://github.com/vagmi/projectmd/releases/download/v#{version}/projectmd-macos-arm64"
    sha256 '0000000000000000000000000000000000000000000000000000000000000000'
  else
    url "https://github.com/vagmi/projectmd/releases/download/v#{version}/projectmd-macos-x86_64"
    sha256 '0000000000000000000000000000000000000000000000000000000000000000'
  end

  def install
    binary_name = Hardware::CPU.arm? ? 'projectmd-macos-arm64' : 'projectmd-macos-x86_64'
    bin.install binary_name => 'projectmd'
  end

  test do
    system "#{bin}/projectmd", '--version'
  end
end
