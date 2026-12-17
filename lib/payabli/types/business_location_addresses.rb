# frozen_string_literal: true

module Payabli
  module Types
    # A location (paypoint) of the business and its own addresses.
    class BusinessLocationAddresses < Internal::Types::Model
      field :paypoint_reference, -> { String }, optional: false, nullable: false, api_name: "paypointReference"

      field :dba_name, -> { String }, optional: false, nullable: true, api_name: "dbaName"

      field :addresses, -> { Internal::Types::Array[Payabli::Types::PaypointAddressResponse] }, optional: false, nullable: false
    end
  end
end
