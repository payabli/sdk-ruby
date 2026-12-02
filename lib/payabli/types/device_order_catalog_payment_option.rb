# frozen_string_literal: true

module Payabli
  module Types
    # A payment option and whether it's available.
    class DeviceOrderCatalogPaymentOption < Internal::Types::Model
      field :code, -> { String }, optional: false, nullable: false

      field :enabled, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :coming_soon, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "comingSoon"
    end
  end
end
