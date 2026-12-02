# frozen_string_literal: true

module Payabli
  module Types
    # One device on an order.
    class DeviceOrderLineDetail < Internal::Types::Model
      field :id, -> { Integer }, optional: false, nullable: false

      field :device_profile_id, -> { Integer }, optional: false, nullable: false, api_name: "deviceProfileId"

      field :profile_code, -> { String }, optional: false, nullable: false, api_name: "profileCode"

      field :name, -> { String }, optional: false, nullable: false

      field :make, -> { String }, optional: false, nullable: false

      field :model, -> { String }, optional: false, nullable: false

      field :quantity, -> { Integer }, optional: false, nullable: false

      field :unit_price, -> { Integer }, optional: false, nullable: false, api_name: "unitPrice"

      field :unit_shipping, -> { Integer }, optional: false, nullable: false, api_name: "unitShipping"

      field :shipping_days, -> { Integer }, optional: false, nullable: false, api_name: "shippingDays"

      field :line_total, -> { Integer }, optional: false, nullable: false, api_name: "lineTotal"

      field :serials, -> { Internal::Types::Array[String] }, optional: false, nullable: false
    end
  end
end
