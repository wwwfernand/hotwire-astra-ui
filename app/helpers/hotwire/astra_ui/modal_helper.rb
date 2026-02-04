module Hotwire
  module AstraUi
    module ModalHelper
      def astra_modal_frame_tag
        turbo_frame_tag "astra_modal"
      end

      def astra_modal(title:, **options, &block)
        render Hotwire::AstraUi::ModalComponent.new(title: title, **options) do
          capture(&block)
        end
      end

      def close_astra_modal_tag(id: "astra_modal")
        turbo_stream.replace id, html: ""
      end
    end
  end
end
