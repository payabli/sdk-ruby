# frozen_string_literal: true

module Payabli
  module Types
    # The bank account fields. Applies to `pay` and `tokenize` when `methods` includes `ach`.
    class PayInSessionFieldsAch < Internal::Types::Model
      field :holder_name, -> { Payabli::Types::PayInSessionFieldRequirement }, optional: true, nullable: false, api_name: "holderName"
    end
  end
end
