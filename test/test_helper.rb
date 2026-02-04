# Configure Rails Environment
ENV["RAILS_ENV"] = "test"

require_relative "../test/dummy/config/environment"
ActiveRecord::Migrator.migrations_paths = [ File.expand_path("../test/dummy/db/migrate", __dir__) ]
require "rails/test_help"
require "view_component/test_helpers"
require "erb"
require "hotwire/astra_ui/ui"
require_relative "../app/helpers/hotwire/astra_ui/modal_helper"
require_relative "../app/components/hotwire/astra_ui/modal_component"

module TestTurboHelpers
  def turbo_frame_tag(id, &block)
    content = block ? capture(&block) : ""
    %(<turbo-frame id="#{ERB::Util.html_escape(id)}">#{content}</turbo-frame>).html_safe
  end

  def turbo_stream
    @__test_turbo_stream ||= Class.new do
      def replace(id, html: "")
        %(<turbo-stream action="replace" target="#{ERB::Util.html_escape(id)}"><template>#{html}</template></turbo-stream>).html_safe
      end
    end.new
  end
end

ActionView::Base.include TestTurboHelpers
ActionView::TestCase.include TestTurboHelpers

# Load fixtures from the engine
if ActiveSupport::TestCase.respond_to?(:fixture_paths=)
  ActiveSupport::TestCase.fixture_paths = [ File.expand_path("fixtures", __dir__) ]
  ActionDispatch::IntegrationTest.fixture_paths = ActiveSupport::TestCase.fixture_paths
  ActiveSupport::TestCase.file_fixture_path = File.expand_path("fixtures", __dir__) + "/files"
  ActiveSupport::TestCase.fixtures :all
end
