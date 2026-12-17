# frozen_string_literal: true

module Payabli
  module Types
    # Changes to the business's legal address. Send only the parts you want
    # to change. Payabli merges them over the stored legal address. A part
    # you send can't be blank. A new legal address also becomes the address
    # of each location that doesn't have its own `physical` address.
    class LegalAddressUpdate < Internal::Types::Model
      field :location, -> { Payabli::Types::BusinessAddressLocation }, optional: true, nullable: false

      field :address_line_1, -> { String }, optional: true, nullable: false, api_name: "addressLine1"

      field :address_line_2, -> { String }, optional: true, nullable: false, api_name: "addressLine2"

      field :city_locality, -> { String }, optional: true, nullable: false, api_name: "cityLocality"

      field :state_province, -> { String }, optional: true, nullable: false, api_name: "stateProvince"

      field :postal_code, -> { String }, optional: true, nullable: false, api_name: "postalCode"

      field :country, -> { String }, optional: true, nullable: false

      field :floor, -> { String }, optional: true, nullable: false

      field :suite_apart_number, -> { String }, optional: true, nullable: false, api_name: "suiteApartNumber"
    end
  end
end
