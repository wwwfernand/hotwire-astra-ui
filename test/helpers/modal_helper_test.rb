require "test_helper"

class ModalHelperTest < ActionView::TestCase
  include Hotwire::AstraUi::ModalHelper

  test "close_astra_modal_tag defaults to astra_modal" do
    output = close_astra_modal_tag

    assert_includes output, "turbo-stream"
    assert_includes output, "astra_modal"
  end

  test "close_astra_modal_tag supports custom id" do
    output = close_astra_modal_tag(id: "astra_modal_next")

    assert_includes output, "astra_modal_next"
  end
end
