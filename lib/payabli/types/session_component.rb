# frozen_string_literal: true

module Payabli
  module Types
    # One embedded component to initialize and its configuration.
    class SessionComponent < Internal::Types::Model
      field :key, -> { String }, optional: true, nullable: false

      field :type, -> { Payabli::Types::SessionComponentType }, optional: false, nullable: false

      field :config, -> { Payabli::Types::PayInSessionConfig }, optional: false, nullable: false
    end
  end
end
