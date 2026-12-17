# frozen_string_literal: true

module Payabli
  module Types
    # Server-side configuration for a Pay In component: what it does, which
    # payment methods it accepts, and what it already knows about the payment
    # and the customer. The component rejects fields that aren't listed here.
    #
    # Which fields apply depends on `operation`:
    #
    # - `pay` and `auth` require `paymentDetails` and `customerData`.
    # - `tokenize` requires `tokenization`, and doesn't allow `paymentDetails`,
    #   `invoiceData`, `forceCustomerCreation`, or `saveIfSuccess`.
    # - `autopay` requires `paymentDetails`, `customerData`, and `autopay`, and
    #   doesn't allow `fields`, `ach`, `defaults.achAccountType`, or
    #   `saveIfSuccess`.
    class PayInSessionConfig < Internal::Types::Model
      field :operation, -> { Payabli::Types::PayInSessionConfigOperation }, optional: true, nullable: false

      field :idempotency_key, -> { String }, optional: true, nullable: false, api_name: "idempotencyKey"

      field :methods, -> { Internal::Types::Array[Payabli::Types::PayInSessionConfigMethodsItem] }, optional: true, nullable: false

      field :fields, -> { Payabli::Types::PayInSessionFields }, optional: true, nullable: false

      field :defaults, -> { Payabli::Types::PayInSessionDefaults }, optional: true, nullable: false

      field :payment_details, -> { Payabli::Types::PayInSessionPaymentDetails }, optional: true, nullable: false, api_name: "paymentDetails"

      field :accepted_card_brands, -> { Internal::Types::Array[Payabli::Types::PayInSessionConfigAcceptedCardBrandsItem] }, optional: true, nullable: false, api_name: "acceptedCardBrands"

      field :tokenization, -> { Payabli::Types::PayInSessionTokenization }, optional: true, nullable: false

      field :ach, -> { Payabli::Types::PayInSessionAch }, optional: true, nullable: false

      field :autopay, -> { Payabli::Types::PayInSessionAutopay }, optional: true, nullable: false

      field :force_customer_creation, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "forceCustomerCreation"

      field :customer_data, -> { Payabli::Types::PayInSessionCustomerData }, optional: true, nullable: false, api_name: "customerData"

      field :invoice_data, -> { Payabli::Types::PayInSessionInvoiceData }, optional: true, nullable: false, api_name: "invoiceData"

      field :save_if_success, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "saveIfSuccess"
    end
  end
end
