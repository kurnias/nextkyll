# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "nextkyll"
  spec.version       = "0.1.0"
  spec.authors       = ["Sindhu Kurnia"]
  spec.email         = ["jekyll@sind.hu"]

  spec.summary       = "A minimal gallery-first Jekyll theme."
  spec.description   = "Nextkyll is a clean, modern, gallery-style Jekyll theme for personal blogs, projects, and photo grids."
  spec.homepage      = "https://sind.hu"
  spec.license       = "MIT"

  spec.required_ruby_version = ">= 2.7.0"

  # IMPORTANT: tells Jekyll this is a theme gem
  spec.metadata["plugin_type"] = "theme"

  # Optional but recommended metadata
  spec.metadata["source_code_uri"] = "https://github.com/kurnias/nextkyll"
  spec.metadata["homepage_uri"]    = "https://sind.hu"

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir[
      "assets/**/*",
      "_layouts/**/*",
      "_includes/**/*",
      "_sass/**/*",
      "_data/**/*",        # optional but useful
      "_config.yml",       # optional default config
      "LICENSE.txt",
      "README.md"
    ]
  end

  # DO NOT over-constrain Jekyll version
  spec.add_runtime_dependency "jekyll", ">= 4.0", "< 5.0"
end
