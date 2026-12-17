# frozen_string_literal: true

module Payabli
  module Types
    module PayInSessionAutopayFrequency
      extend Payabli::Internal::Types::Enum

      WEEKLY = "weekly"
      EVERY_2_WEEKS = "every2weeks"
      MONTHLY = "monthly"
      EVERY_3_MONTHS = "every3months"
      EVERY_6_MONTHS = "every6months"
      ANNUALLY = "annually"
    end
  end
end
