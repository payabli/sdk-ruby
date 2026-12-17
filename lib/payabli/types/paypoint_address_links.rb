# frozen_string_literal: true

module Payabli
  module Types
    # Hypermedia links for a location's addresses.
    class PaypointAddressLinks < Internal::Types::Model
      field :self_, -> { String }, optional: true, nullable: false, api_name: "self"

      field :paypoint, -> { String }, optional: true, nullable: false
    end
  end
end
