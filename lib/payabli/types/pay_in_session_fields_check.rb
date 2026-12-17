# frozen_string_literal: true

module Payabli
  module Types
    # The check fields. Applies to `pay` when `methods` includes `check`.
    class PayInSessionFieldsCheck < Internal::Types::Model
      field :holder_name, -> { Payabli::Types::PayInSessionFieldRequirement }, optional: true, nullable: false, api_name: "holderName"
    end
  end
end
