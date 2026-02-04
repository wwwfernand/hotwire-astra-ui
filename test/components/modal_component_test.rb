require "test_helper"
require "view_component/test_case"

class ModalComponentTest < ViewComponent::TestCase
  def turbo_frame_tag(id, &block)
    content = block ? view_context.capture(&block) : ""
    %(<turbo-frame id="#{ERB::Util.html_escape(id)}">#{content}</turbo-frame>).html_safe
  end

  def test_renders_size_and_backdrop_options
    rendered = render_inline(
      Hotwire::AstraUi::ModalComponent.new(
        title: "Hello",
        size: :lg,
        backdrop_close: false,
        return_focus: "#trigger"
      )
    ) { "Body" }

    output = rendered.to_html
    assert_includes output, "astra-modal-container"
    assert_includes output, "astra-modal-size-lg"
    assert_includes output, "data-hotwire-astra-ui-modal-backdrop-close-value=\"false\""
    assert_includes output, "data-hotwire-astra-ui-modal-return-focus-value"
  end

  def test_title_is_optional
    rendered = render_inline(Hotwire::AstraUi::ModalComponent.new(title: nil)) { "Body" }

    refute_includes rendered.to_html, "<h2"
  end
end
