# frozen_string_literal: true

module Payabli
  module Types
    # The order's shipping and tracking details.
    class DeviceOrderShipment < Internal::Types::Model
      field :tracking_carrier, -> { String }, optional: false, nullable: true, api_name: "trackingCarrier"

      field :tracking_number, -> { String }, optional: false, nullable: true, api_name: "trackingNumber"

      field :expected_ship_at, -> { String }, optional: false, nullable: true, api_name: "expectedShipAt"

      field :dispatched_at, -> { String }, optional: false, nullable: true, api_name: "dispatchedAt"

      field :delivered_at, -> { String }, optional: false, nullable: true, api_name: "deliveredAt"

      field :canceled_at, -> { String }, optional: false, nullable: true, api_name: "canceledAt"

      field :cancel_reason, -> { String }, optional: false, nullable: true, api_name: "cancelReason"

      field :tracking_url, -> { String }, optional: false, nullable: true, api_name: "trackingUrl"

      field :events, -> { Internal::Types::Array[Payabli::Types::DeviceOrderTrackingEvent] }, optional: false, nullable: false
    end
  end
end
