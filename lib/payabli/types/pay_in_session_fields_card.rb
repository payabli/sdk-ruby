# frozen_string_literal: true

module Payabli
  module Types
    # The card fields. Applies to `pay`, `auth`, and `tokenize` when `methods` includes `card`.
    class PayInSessionFieldsCard < Internal::Types::Model
      field :holder_name, -> { Payabli::Types::PayInSessionFieldRequirement }, optional: true, nullable: false, api_name: "holderName"

      field :cvv, -> { Payabli::Types::PayInSessionFieldRequirement }, optional: true, nullable: false

      field :postal_code, -> { Payabli::Types::PayInSessionFieldRequirement }, optional: true, nullable: false, api_name: "postalCode"
    end
  end
end
