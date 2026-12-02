# frozen_string_literal: true

module Payabli
  module Types
    # Whether device ordering is enabled for the entry.
    class DeviceOrderEnabledResponse < Internal::Types::Model
      field :enabled, -> { Internal::Types::Boolean }, optional: false, nullable: false
    end
  end
end
