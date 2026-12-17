# frozen_string_literal: true

module Payabli
  module Types
    class BadRequestErrorBody < Internal::Types::Model
      extend Payabli::Internal::Types::Union

      member -> { Payabli::Types::SessionInitResponse }

      member -> { Payabli::Types::SessionValidationProblem }
    end
  end
end
