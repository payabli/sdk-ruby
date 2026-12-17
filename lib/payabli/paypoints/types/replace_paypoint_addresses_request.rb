# frozen_string_literal: true

module Payabli
  module Paypoints
    module Types
      class ReplacePaypointAddressesRequest < Internal::Types::Model
        field :paypoint_reference, -> { String }, optional: false, nullable: false, api_name: "paypointReference"

        field :addresses, -> { Internal::Types::Array[Payabli::Types::PaypointAddressRequest] }, optional: false, nullable: false
      end
    end
  end
end
