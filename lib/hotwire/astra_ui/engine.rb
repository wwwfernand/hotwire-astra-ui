module Hotwire
  module AstraUi
    class Engine < ::Rails::Engine
      # This hook allows the host app to see the engine's assets
      initializer "hotwire_astra_ui.assets" do |app|
        app.config.assets.paths << root.join("app/javascript")
      end

      # This automatically pins the engine's JS in the host's importmap
      initializer "hotwire_astra_ui.importmap", before: "importmap" do |app|
        (app.config.importmap.paths ||= []) << root.join("config/importmap.rb")
      end
    end
  end
end
