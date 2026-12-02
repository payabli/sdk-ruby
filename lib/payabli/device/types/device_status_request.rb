# frozen_string_literal: true

module Payabli
  module Device
    module Types
      class DeviceStatusRequest < Internal::Types::Model
        field :entry, -> { String }, optional: false, nullable: false

        field :device_id, -> { String }, optional: false, nullable: false, api_name: "deviceId"

        field :device_status, -> { Integer }, optional: false, nullable: false, api_name: "deviceStatus"
      end
    end
  end
end
