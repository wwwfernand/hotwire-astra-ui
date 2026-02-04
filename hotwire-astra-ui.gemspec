require_relative "lib/hotwire/astra_ui/version"

Gem::Specification.new do |spec|
  spec.name        = "hotwire-astra-ui"
  spec.version     = Hotwire::AstraUi::VERSION
  spec.authors     = [ "Fernand" ]
  spec.email       = [ ENV.fetch("HOTWIRE_ASTRA_UI_EMAIL") ]
  spec.homepage    = "https://www.digi-archive.com/articles/hotwire-astra-ui"
  spec.summary     = "Accessible Hotwire modal component for Rails (Turbo + Stimulus) with Importmap support"
  spec.description = "Hotwire Astra UI provides production-ready, accessible modal dialogs for Rails apps using Turbo Frames and Stimulus. Importmap-friendly, server-rendered, and framework-free, with stacked modals, CSS-driven animations, and full customization via CSS variables."
  spec.license     = "MIT"

  # Prevent pushing this gem to RubyGems.org. To allow pushes either set the "allowed_push_host"
  # to allow pushing to a single host or delete this section to allow pushing to any host.
  spec.metadata["allowed_push_host"] = "https://rubygems.org/"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/wwwfernand/hotwire-astra-ui"
  spec.metadata["changelog_uri"] = "https://github.com/wwwfernand/hotwire-astra-ui/blob/main/CHANGELOG.md"

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir["{app,config,db,lib}/**/*", "MIT-LICENSE", "Rakefile", "README.md"]
  end

  spec.add_dependency "rails", ">= 8.1.2"
  spec.add_dependency "view_component"
  spec.add_dependency "turbo-rails"
  spec.add_dependency "stimulus-rails"
  spec.add_dependency "importmap-rails"
end
