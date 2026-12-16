# frozen_string_literal: true

require "gutrb"
require "krnlrb"
require "frnlrb"
require "kloksrb"

module FloksRB
  VERSION = "0.1.0"

  FloksContract = Struct.new(:id, :surface, :version, keyword_init: true) do
    def initialize(id:, surface:, version: "0.1.0")
      super
    end

    def valid?
      !GutRB::StringConcepts.blank?(id) && %w[ui canvas-ui].include?(surface)
    end
  end

  CanvasNode = Struct.new(:id, :x, :y, :width, :height, :kind, :selected, keyword_init: true) do
    def initialize(id:, x: 0.0, y: 0.0, width: 160.0, height: 80.0, kind: "node", selected: false)
      super
    end

    def contains?(px, py)
      px >= x && px <= x + width && py >= y && py <= y + height
    end
  end

  CanvasEdge = Struct.new(:src, :dst, :label, keyword_init: true) do
    def initialize(src:, dst:, label: "")
      super
    end
  end

  class CanvasViewport
    attr_accessor :zoom, :pan_x, :pan_y

    def initialize(zoom = 1.0, pan_x = 0.0, pan_y = 0.0)
      @zoom = zoom
      @pan_x = pan_x
      @pan_y = pan_y
    end

    def pan(dx, dy)
      @pan_x += dx
      @pan_y += dy
    end
  end

  class CanvasGraph
    attr_reader :nodes, :edges, :viewport

    def initialize
      @nodes = {}
      @edges = []
      @viewport = CanvasViewport.new
    end

    def add_node(node)
      @nodes[node.id] = node
    end

    def connect(src, dst, label = "")
      @edges << CanvasEdge.new(src: src, dst: dst, label: label)
    end

    def move_node(node_id, x, y)
      return false unless @nodes.key?(node_id)

      @nodes[node_id].x = x
      @nodes[node_id].y = y
      true
    end

    def hit_test(px, py)
      found = @nodes.values.find { |n| n.contains?(px, py) }
      found&.id
    end
  end

  class UiRenderer
    attr_reader :panels

    def initialize
      @panels = {}
    end

    def mount_panel(panel_id, title, props = {})
      @panels[panel_id] = { id: panel_id, title: title, props: props.dup }
    end

    def render_summary
      @panels.values.map { |p| "#{p[:id]}:#{p[:title]}" }
    end
  end

  class FloksRuntime
    attr_reader :aiko, :ui, :canvas

    def initialize(aiko = KloksRB::AikoRuntime.new)
      @aiko = aiko
      @ui = UiRenderer.new
      @canvas = CanvasGraph.new
    end
  end
end
