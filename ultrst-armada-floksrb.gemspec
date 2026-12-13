Gem::Specification.new do |spec|
  spec.name          = "ultrst-armada-floksrb"
  spec.version       = "0.1.0"
  spec.authors       = ["dinilmusick"]
  spec.summary       = "ULTRST-Armada reusable UI components built on FrnlRB and KloksRB (Skipo ecosystem)"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.2"
  spec.files         = Dir["lib/**/*.rb"]
  spec.require_paths = ["lib"]
  spec.add_dependency "ultrst-armada-frnlrb", ">= 0.1.0"
  spec.add_dependency "ultrst-armada-kloksrb", ">= 0.1.0"
end
