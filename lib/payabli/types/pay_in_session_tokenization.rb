# frozen_string_literal: true

module Payabli
  module Types
    # How to save the payment method. Required for `tokenize`, and not allowed
    # for other operations.
    class PayInSessionTokenization < Internal::Types::Model
      field :lifetime, -> { Payabli::Types::PayInSessionTokenizationLifetime }, optional: false, nullable: false

      field :customer_mode, -> { Payabli::Types::PayInSessionTokenizationCustomerMode }, optional: false, nullable: false, api_name: "customerMode"

      field :force_customer_creation, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "forceCustomerCreation"

      field :ach_validation, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "achValidation"

      field :method_description, -> { String }, optional: true, nullable: false, api_name: "methodDescription"

      field :method_type, -> { Integer }, optional: true, nullable: false, api_name: "methodType"
    end
  end
end
