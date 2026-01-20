class Projectmd < Formula
  desc 'A project management tool for developers'
  homepage 'https://github.com/vagmi/projectmd'
  version '0.1.0' # This will be updated by the workflow

  if Hardware::CPU.arm?
    url "https://github.com/vagmi/projectmd/releases/download/v#{version}/projectmd-macos-arm64"
    sha256 'a962cd635199fc03db1b61855af4c33e60cb5839d7e5f82301fffed6ac8ef243'
  else
    url "https://github.com/vagmi/projectmd/releases/download/v#{version}/projectmd-macos-x86_64"
    sha256 '4dd8bc72bcfc115fb25609824f14264fea83590622a7609ea67a2ed7bbb0acc1'
  end

  def install
    binary_name = Hardware::CPU.arm? ? 'projectmd-macos-arm64' : 'projectmd-macos-x86_64'
    bin.install binary_name => 'projectmd'
  end

  test do
    system "#{bin}/projectmd", '--version'
  end
end
