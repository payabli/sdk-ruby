# frozen_string_literal: true

module Payabli
  module Types
    # A device you can order.
    class DeviceOrderCatalogItem < Internal::Types::Model
      field :id, -> { Integer }, optional: false, nullable: false

      field :profile_code, -> { String }, optional: false, nullable: false, api_name: "profileCode"

      field :name, -> { String }, optional: false, nullable: false

      field :make, -> { String }, optional: false, nullable: false

      field :model, -> { String }, optional: false, nullable: false

      field :description, -> { String }, optional: false, nullable: true

      field :images, -> { Internal::Types::Array[String] }, optional: false, nullable: false

      field :specifications, -> { Internal::Types::Hash[String, String] }, optional: false, nullable: true

      field :retail_cost, -> { Integer }, optional: false, nullable: false, api_name: "retailCost"

      field :shipping_rate, -> { Integer }, optional: false, nullable: false, api_name: "shippingRate"

      field :shipping_days, -> { Integer }, optional: false, nullable: false, api_name: "shippingDays"

      field :supports_bill_to_paypoint, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "supportsBillToPaypoint"
    end
  end
end
