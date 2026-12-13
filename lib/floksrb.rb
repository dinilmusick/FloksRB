# frozen_string_literal: true

require "gutrb"
require "frnlrb"
require "kloksrb"

module FloksRB
  VERSION = "0.1.0"

  class ComponentRegistry
    def initialize(store: FrnlRB::StateStore.new, capabilities: KloksRB::CapabilityRegistry.new)
      @store = store
      @capabilities = capabilities
      @components = {}
    end

    attr_reader :store, :capabilities

    def register(name, &renderer)
      slug = GutRB.normalize_slug(name)
      GutRB.invariant(!slug.empty?, "Component name is required")
      GutRB.invariant(block_given?, "Component renderer block is required")
      @components[slug] = renderer
      slug
    end

    def render(name, props = {})
      slug = GutRB.normalize_slug(name)
      renderer = @components[slug]
      raise KeyError, "Unknown component: #{name}" unless renderer

      renderer.call(props, @store.snapshot, @capabilities)
    end

    def list
      @components.keys
    end
  end
end
