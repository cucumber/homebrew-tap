# Generated with JReleaser 1.26.0 at 2026-09-22T22:41:41.949478756Z

class CucumberMessages < Formula
  desc "A commandline interface to work with Cucumber Messages"
  homepage "https://cucumber.io"
  version "0.3.5"
  license "MIT AND Apache-2.0 AND (GPL-2.0 WITH Classpath-exception-2.0)"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/cucumber/messages-cli/releases/download/v0.3.5/cucumber-messages-standalone-0.3.5-linux-aarch_64.zip"
    sha256 "04d8ec3b29f27184fe01c35a5c50f0c438f9c7536c71dc0cafb04e3de0f6751c"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/cucumber/messages-cli/releases/download/v0.3.5/cucumber-messages-standalone-0.3.5-linux-x86_64.zip"
    sha256 "f63da981bd9715efaa04555ef53ad5b00fa0bc01ad3a79c60b4e14c3aebdd484"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/cucumber/messages-cli/releases/download/v0.3.5/cucumber-messages-standalone-0.3.5-osx-aarch_64.zip"
    sha256 "c07bf8ac84dc53529b85db55eb59637646436df653b8df52c51bc0a7d5929061"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/cucumber/messages-cli/releases/download/v0.3.5/cucumber-messages-standalone-0.3.5-osx-x86_64.zip"
    sha256 "a823a74be27a519b124c3650db4ae719b5761cfa7ea4e8eb1cee7ee2d593185b"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/cucumber-messages" => "cucumber-messages"
  end

  def post_install
    if OS.mac?
      Dir["#{libexec}/lib/**/*.dylib"].each do |dylib|
        chmod 0664, dylib
        MachO::Tools.change_dylib_id(dylib, "@rpath/#{File.basename(dylib)}")
        MachO.codesign!(dylib)
        chmod 0444, dylib
      end
    end
  end

  test do
    output = shell_output("#{bin}/cucumber-messages --version")
    assert_match "0.3.5", output
  end
end
