# frozen_string_literal: true

require_relative "lib/oj_electronics/version"

Gem::Specification.new do |s|
  s.name = "ojelectronics"
  s.version = OJElectronics::VERSION
  s.platform = Gem::Platform::RUBY
  s.authors = ["Cody Cutrer"]
  s.email = "cody@cutrer.com'"
  s.homepage = "https://github.com/ccutrer/ruby-ojelectronics"
  s.summary = "Interact with OJ Electronics/DITRA HEAT floor thermostats via MQTT"
  s.license = "MIT"
  s.metadata = {
    "rubygems_mfa_required" => "true"
  }

  s.bindir = "exe"
  s.executables = Dir["exe/*"].map { |f| File.basename(f) }
  s.files = Dir["{exe,lib}/**/*"]

  s.required_ruby_version = ">= 3.3"

  s.add_dependency "activesupport", "~> 8.1.4"
  s.add_dependency "faraday-net_http_persistent", "~> 2.3"
  s.add_dependency "faraday-retry", "~> 2.4"
  s.add_dependency "homie-mqtt", "~> 1.6"
end
