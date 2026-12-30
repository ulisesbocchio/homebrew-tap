class Jasypt < Formula
  desc "CLI for encrypting and decrypting Spring Boot properties with jasypt-spring-boot"
  homepage "https://github.com/ulisesbocchio/jasypt-spring-boot"
  url "https://github.com/ulisesbocchio/jasypt-spring-boot/releases/download/jasypt-spring-boot-parent-7.0.0/jasypt-cli-7.0.0-exec.jar"
  version "7.0.0"
  sha256 "f60affa202f2e2095227598d07cfc244e445b866eae88c00d3746334f243e515"
  license "MIT"

  depends_on "openjdk"

  def install
    libexec.install "jasypt-cli-7.0.0-exec.jar"
    bin.write_jar_script libexec/"jasypt-cli-7.0.0-exec.jar", "jasypt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jasypt --version")

    with_env("JASYPT_ENCRYPTOR_PASSWORD" => "homebrew-test-password") do
      encrypted = shell_output(
        "#{bin}/jasypt encrypt-value --password-env JASYPT_ENCRYPTOR_PASSWORD --value hello-brew"
      ).strip
      assert_match(/\AENC\(.+\)\z/, encrypted)

      decrypted = shell_output(
        "#{bin}/jasypt decrypt-value --password-env JASYPT_ENCRYPTOR_PASSWORD --value '#{encrypted}'"
      ).strip
      assert_equal "hello-brew", decrypted
    end
  end
end
