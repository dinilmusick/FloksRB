# frozen_string_literal: true

require "minitest/autorun"
require "floksrb"

class FloksRBTest < Minitest::Test
  def test_floksrb_parity
    assert FloksRB::FloksContract.new(id: "f1", surface: "canvas-ui").valid?
    refute FloksRB::FloksContract.new(id: "f2", surface: "unknown").valid?

    rt = FloksRB::FloksRuntime.new
    rt.ui.mount_panel("nav", "Navigation", collapsed: false)
    assert_equal ["nav:Navigation"], rt.ui.render_summary

    rt.canvas.add_node(FloksRB::CanvasNode.new(id: "n1", x: 10, y: 20, width: 100, height: 50))
    rt.canvas.add_node(FloksRB::CanvasNode.new(id: "n2", x: 200, y: 20))
    rt.canvas.connect("n1", "n2", "next")
    assert_equal "n1", rt.canvas.hit_test(50, 40)
    assert rt.canvas.move_node("n1", 300, 300)
    assert_nil rt.canvas.hit_test(50, 40)
    rt.canvas.viewport.pan(15, -5)
    assert_equal [15, -5], [rt.canvas.viewport.pan_x, rt.canvas.viewport.pan_y]
  end
end
