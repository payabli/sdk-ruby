# frozen_string_literal: true

module Payabli
  module Types
    module PaypointAddressType
      extend Payabli::Internal::Types::Enum

      PHYSICAL = "physical"
      BILLING = "billing"
      MAILING = "mailing"
      SHIPPING = "shipping"
      REMITTANCE = "remittance"
    end
  end
end
