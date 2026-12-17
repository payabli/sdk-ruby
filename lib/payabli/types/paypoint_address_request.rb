# frozen_string_literal: true

module Payabli
  module Types
    # One of a location's own addresses. Each address must be complete:
    # `type`, `addressLine1`, `cityLocality`, `stateProvince`, `postalCode`,
    # and `country` are required.
    class PaypointAddressRequest < Internal::Types::Model
      field :type, -> { Payabli::Types::PaypointAddressType }, optional: false, nullable: false

      field :location, -> { Payabli::Types::BusinessAddressLocation }, optional: true, nullable: false

      field :address_line_1, -> { String }, optional: false, nullable: false, api_name: "addressLine1"

      field :address_line_2, -> { String }, optional: true, nullable: false, api_name: "addressLine2"

      field :city_locality, -> { String }, optional: false, nullable: false, api_name: "cityLocality"

      field :state_province, -> { String }, optional: false, nullable: false, api_name: "stateProvince"

      field :postal_code, -> { String }, optional: false, nullable: false, api_name: "postalCode"

      field :country, -> { String }, optional: false, nullable: false

      field :floor, -> { String }, optional: true, nullable: false

      field :suite_apart_number, -> { String }, optional: true, nullable: false, api_name: "suiteApartNumber"
    end
  end
end
