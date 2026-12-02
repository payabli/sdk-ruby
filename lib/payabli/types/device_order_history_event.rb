# frozen_string_literal: true

module Payabli
  module Types
    # One event in the order's history.
    class DeviceOrderHistoryEvent < Internal::Types::Model
      field :at, -> { String }, optional: false, nullable: false

      field :event, -> { String }, optional: false, nullable: false

      field :from_status, -> { Payabli::Types::DeviceOrderStatus }, optional: false, nullable: true, api_name: "fromStatus"

      field :to_status, -> { Payabli::Types::DeviceOrderStatus }, optional: false, nullable: false, api_name: "toStatus"

      field :acting_user, -> { String }, optional: false, nullable: false, api_name: "actingUser"

      field :note, -> { String }, optional: false, nullable: true
    end
  end
end
