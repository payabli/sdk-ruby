# frozen_string_literal: true

module Payabli
  module Types
    # Default values the component pre-selects.
    class PayInSessionDefaults < Internal::Types::Model
      field :ach_account_type, -> { Payabli::Types::PayInSessionDefaultsAchAccountType }, optional: true, nullable: false, api_name: "achAccountType"
    end
  end
end
