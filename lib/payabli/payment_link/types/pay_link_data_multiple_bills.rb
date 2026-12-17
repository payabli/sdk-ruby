# frozen_string_literal: true

module Payabli
  module PaymentLink
    module Types
      class PayLinkDataMultipleBills < Internal::Types::Model
        field :entry_point, -> { String }, optional: false, nullable: false, api_name: "entryPoint"

        field :bill_ids, -> { Integer }, optional: true, nullable: false, api_name: "billIds"

        field :mail_2, -> { String }, optional: true, nullable: false, api_name: "mail2"

        field :amount_fixed, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "amountFixed"

        field :expiration_date, -> { String }, optional: true, nullable: false, api_name: "expirationDate"

        field :idempotency_key, -> { String }, optional: true, nullable: false, api_name: "idempotencyKey"

        field :body, -> { Payabli::Types::PaymentPageRequestBodyOut }, optional: false, nullable: false
      end
    end
  end
end
