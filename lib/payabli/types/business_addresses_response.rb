# frozen_string_literal: true

module Payabli
  module Types
    # A business's legal address and the locations that have their own addresses.
    class BusinessAddressesResponse < Internal::Types::Model
      field :legal_address, -> { Payabli::Types::BusinessAddressResponse }, optional: false, nullable: true, api_name: "legalAddress"

      field :locations, -> { Internal::Types::Array[Payabli::Types::BusinessLocationAddresses] }, optional: false, nullable: false
    end
  end
end
