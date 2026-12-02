# frozen_string_literal: true

module Payabli
  module Types
    # The device and its status after the request.
    class DeviceLifecycleData < Internal::Types::Model
      field :device_id, -> { String }, optional: false, nullable: false, api_name: "deviceId"

      field :device_status, -> { Integer }, optional: false, nullable: false, api_name: "deviceStatus"

      field :correlation_id, -> { String }, optional: true, nullable: false, api_name: "correlationId"

      field :message, -> { String }, optional: false, nullable: false
    end
  end
end
