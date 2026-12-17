# frozen_string_literal: true

module Payabli
  module Types
    module PayInSessionConfigOperation
      extend Payabli::Internal::Types::Enum

      PAY = "pay"
      AUTH = "auth"
      TOKENIZE = "tokenize"
      AUTOPAY = "autopay"
    end
  end
end
