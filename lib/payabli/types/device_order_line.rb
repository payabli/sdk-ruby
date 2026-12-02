# frozen_string_literal: true

module Payabli
  module Types
    # One device in the order and how many units to order.
    class DeviceOrderLine < Internal::Types::Model
      field :device_profile_id, -> { Integer }, optional: false, nullable: false, api_name: "deviceProfileId"

      field :quantity, -> { Integer }, optional: false, nullable: false
    end
  end
end
