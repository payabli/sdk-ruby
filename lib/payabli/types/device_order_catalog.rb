# frozen_string_literal: true

module Payabli
  module Types
    # The devices you can order and the options for ordering them.
    class DeviceOrderCatalog < Internal::Types::Model
      field :items, -> { Internal::Types::Array[Payabli::Types::DeviceOrderCatalogItem] }, optional: false, nullable: false

      field :payment_options, -> { Internal::Types::Array[Payabli::Types::DeviceOrderCatalogPaymentOption] }, optional: false, nullable: false, api_name: "paymentOptions"

      field :terms_url, -> { String }, optional: false, nullable: false, api_name: "termsUrl"

      field :carriers, -> { Internal::Types::Array[String] }, optional: false, nullable: false
    end
  end
end
