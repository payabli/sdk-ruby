# frozen_string_literal: true

module Payabli
  module Types
    # A postal address on an order.
    class DeviceOrderAddressDetail < Internal::Types::Model
      field :name, -> { String }, optional: false, nullable: true

      field :company, -> { String }, optional: false, nullable: true

      field :line_1, -> { String }, optional: false, nullable: false, api_name: "line1"

      field :line_2, -> { String }, optional: false, nullable: true, api_name: "line2"

      field :city, -> { String }, optional: false, nullable: false

      field :state, -> { String }, optional: false, nullable: false

      field :zip, -> { String }, optional: false, nullable: false

      field :country, -> { String }, optional: false, nullable: false
    end
  end
end
