# frozen_string_literal: true

module Payabli
  module Types
    # A postal address for billing or shipping.
    class DeviceOrderAddress < Internal::Types::Model
      field :name, -> { String }, optional: true, nullable: false

      field :company, -> { String }, optional: true, nullable: false

      field :line_1, -> { String }, optional: false, nullable: false, api_name: "line1"

      field :line_2, -> { String }, optional: true, nullable: false, api_name: "line2"

      field :city, -> { String }, optional: false, nullable: false

      field :state, -> { String }, optional: false, nullable: false

      field :zip, -> { String }, optional: false, nullable: false

      field :country, -> { String }, optional: true, nullable: false
    end
  end
end
