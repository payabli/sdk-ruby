# frozen_string_literal: true

module Payabli
  module Types
    # The visual theme applied to every component in the session.
    class SessionTheme < Internal::Types::Model
      field :inherit, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false
    end
  end
end
