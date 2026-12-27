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

  spec.metadata["plugin_type"]      = "theme"
  spec.metadata["source_code_uri"]  = "https://github.com/kurnias/nextkyll"
  spec.metadata["homepage_uri"]     = "https://sind.hu"

  spec.require_paths = ["lib"]

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir[
      "assets/**/*",
      "_layouts/**/*",
      "_includes/**/*",
      "_sass/**/*",
      "_data/**/*",
      "lib/**/*.rb",
      "_config.yml",
      "LICENSE.txt",
      "README.md"
    ]
  end

  spec.add_runtime_dependency "jekyll",           ">= 4.0", "< 5.0"
  spec.add_runtime_dependency "rouge",            "~> 4.0"
  spec.add_runtime_dependency "kramdown-parser-gfm", "~> 1.0"
  spec.add_runtime_dependency "jekyll-seo-tag",   "~> 2.8"
  spec.add_runtime_dependency "jekyll-sitemap",   "~> 1.4"
end

