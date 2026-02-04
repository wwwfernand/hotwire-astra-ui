module HotwireAstraUi
  module Generators
    class InstallGenerator < Rails::Generators::Base
      source_root File.expand_path("templates", __dir__)

      desc "Configures the application for Hotwire Astra UI"

      def add_turbo_frame_to_layout
        layout_file = "app/views/layouts/application.html.erb"

        if File.exist?(layout_file)
          # Check if it's already there to avoid duplicates
          if File.read(layout_file).include?('turbo_frame_tag "astra_modal"')
            say_status("skipped", "turbo_frame_tag already exists in application.html.erb", :yellow)
          else
            # Insert before the closing body tag
            insert_into_file layout_file, "\n    <%= turbo_frame_tag \"astra_modal\" %>", before: /^  <\/body>/
            say_status("inserted", "turbo_frame_tag into application.html.erb", :green)
          end
        else
          say_status("error", "application.html.erb not found. Please add <%= turbo_frame_tag 'astra_modal' %> manually.", :red)
        end
      end

      def create_initializer
        initializer "hotwire_astra_ui.rb" do
          <<~RUBY
            # Configuration for Hotwire Astra UI
            # You can add global theme settings here later
          RUBY
        end
      end

      def register_stimulus_controller
        controllers_index = "app/javascript/controllers/index.js"
        import_line = 'import HotwireAstraUiModalController from "hotwire_astra_ui/modal_controller"'
        register_line = 'application.register("hotwire-astra-ui-modal", HotwireAstraUiModalController)'

        if File.exist?(controllers_index)
          file_contents = File.read(controllers_index)

          if file_contents.include?(import_line) || file_contents.include?(register_line)
            say_status("skipped", "Stimulus controller already registered in controllers/index.js", :yellow)
          else
            append_to_file controllers_index, "\n#{import_line}\n#{register_line}\n"
            say_status("inserted", "Registered Hotwire Astra UI Stimulus controller", :green)
          end
        else
          say_status("warning", "controllers/index.js not found. Please register the controller manually.", :yellow)
        end
      end

      def show_post_install_message
        say "\n🚀 Hotwire Astra UI is installed!", :magenta
        say "1. Use data-turbo-frame='astra_modal' on your links."
        say "2. Render the component: render Hotwire::AstraUi::ModalComponent.new(title: 'Hello')"
      end
    end
  end
end
