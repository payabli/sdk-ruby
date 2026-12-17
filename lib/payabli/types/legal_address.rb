# frozen_string_literal: true

module Payabli
  module Types
    # The business's legal address. A business has one address, its legal
    # address, so this object has no `type`. When you send it,
    # `addressLine1`, `cityLocality`, `stateProvince`, `postalCode`, and
    # `country` are required. The card processor registers the business at
    # this address. A location's own addresses, such as its physical or
    # mailing address, belong to its paypoint. See
    # [Replace a paypoint's addresses](/developers/api-reference/paypoints/replace-paypoint-addresses).
    class LegalAddress < Internal::Types::Model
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
