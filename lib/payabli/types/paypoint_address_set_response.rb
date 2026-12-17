# frozen_string_literal: true

module Payabli
  module Types
    # A location's own addresses and the address Payabli uses for the location.
    class PaypointAddressSetResponse < Internal::Types::Model
      field :addresses, -> { Internal::Types::Array[Payabli::Types::PaypointAddressResponse] }, optional: false, nullable: false

      field :location_address, -> { Payabli::Types::BusinessAddressResponse }, optional: false, nullable: true, api_name: "locationAddress"

      field :location_source, -> { Payabli::Types::PaypointAddressSetResponseLocationSource }, optional: false, nullable: true, api_name: "locationSource"

      field :links, -> { Payabli::Types::PaypointAddressLinks }, optional: false, nullable: false, api_name: "_links"
    end
  end
end
