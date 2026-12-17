# frozen_string_literal: true

module Payabli
  module Types
    module PayInSessionConfigMethodsItem
      extend Payabli::Internal::Types::Enum

      CARD = "card"
      ACH = "ach"
      CHECK = "check"
      APPLEPAY = "applepay"
      GOOGLEPAY = "googlepay"
    end
  end
end
