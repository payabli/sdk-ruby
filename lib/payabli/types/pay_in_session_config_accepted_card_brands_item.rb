# frozen_string_literal: true

module Payabli
  module Types
    module PayInSessionConfigAcceptedCardBrandsItem
      extend Payabli::Internal::Types::Enum

      VISA = "Visa"
      MASTERCARD = "Mastercard"
      AMEX = "Amex"
      DISCOVER = "Discover"
      JCB = "Jcb"
      DINERS = "Diners"
    end
  end
end
