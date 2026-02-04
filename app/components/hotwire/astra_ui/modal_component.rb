module Hotwire::AstraUi
  class ModalComponent < ViewComponent::Base
    def initialize(
      title: nil,
      id: nil,
      theme_class: "astra-default",
      aria_label: "Dialog",
      size: :md,
      backdrop_close: true,
      return_focus: nil
    )
      @title = title
      # Default to the base 'astra_modal' if no specific ID is provided
      @id = id || "astra_modal"
      @theme_class = theme_class
      @aria_label = aria_label
      @size = size
      @backdrop_close = backdrop_close
      @return_focus = return_focus
    end

    def next_modal_id
      "#{@id}_next"
    end

    def title_id
      "#{@id}_title"
    end

    def aria_label
      @aria_label
    end

    def size_class
      return nil if @size.nil?

      "astra-modal-size-#{@size}"
    end

    def backdrop_close_value
      @backdrop_close ? "true" : "false"
    end

    def return_focus
      @return_focus
    end
  end
end
