require "importmap-rails"
require "view_component"
require "hotwire/astra_ui/version"
require "hotwire/astra_ui/engine"

module Hotwire
  module AstraUi
    # Namespace module for the gem. Loading this file wires up the engine
    # and version, which is enough for the host app to mount assets and
    # importmap pins.
  end
end
