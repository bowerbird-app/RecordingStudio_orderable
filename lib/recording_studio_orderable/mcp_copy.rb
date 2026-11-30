# frozen_string_literal: true

require_relative "mcp_copy/copy"

module RecordingStudioOrderable
  module McpCopy
    VERBS = {
      "order" => :reorder,
      "move" => :move_position
    }.freeze

    module_function

    def register!
      return unless tool_name_ready?
      return unless ::RecordingStudioMcp.respond_to?(:register_tool)

      registrations.each { |registration| ::RecordingStudioMcp.register_tool(**registration) }
    end

    def tool_names
      registrations.map { |tool| tool.fetch(:name) }
    end

    def registrations
      return [] unless tool_name_ready?

      orderable_parents.flat_map { |parent| tools_for(parent, token_for(parent)) }
    end

    def orderable_parents
      RecordingStudio.configuration.enabled_recordable_types_for(:orderable)
    end

    def token_for(type_name)
      ::RecordingStudioMcp.tool_name(type_name, "order").delete_prefix("order_")
    end

    def tool_name_ready?
      defined?(::RecordingStudioMcp) && ::RecordingStudioMcp.respond_to?(:tool_name)
    end

    def tools_for(parent, noun)
      VERBS.map { |verb, action| tool_for(parent, noun, verb, action) }
    end

    def tool_for(parent, noun, verb, action)
      {
        name: "#{verb}_#{noun}",
        type: parent,
        action: action,
        title: title_for(verb, noun),
        description: action == :reorder ? Copy::REORDER : Copy::MOVE,
        input: input_for(action),
        output: Copy::OUTPUTS.fetch(action)
      }
    end

    def title_for(verb, noun)
      label = noun.tr("_", " ")
      verb == "order" ? "Order #{label}" : "Move #{label}"
    end

    def input_for(action)
      { "id" => Copy::ID_INPUT }.merge(field_inputs(action))
    end

    def field_inputs(action)
      fields = RecordingStudio::Orderable::Api::ACTIONS.fetch(action).fetch(:fields)
      copy = Copy::FIELD_COPY.fetch(action)
      fields.to_h { |field, _spec| [field.to_s, { description: copy.fetch(field.to_s) }] }
    end
    private_class_method :orderable_parents, :token_for, :tool_name_ready?, :tools_for, :tool_for,
                         :title_for, :input_for, :field_inputs
  end
end
