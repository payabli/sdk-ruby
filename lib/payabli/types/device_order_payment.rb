# frozen_string_literal: true

module Payabli
  module Types
    # The order's payment details.
    class DeviceOrderPayment < Internal::Types::Model
      field :payment_option, -> { Payabli::Types::DeviceOrderPaymentOption }, optional: false, nullable: false, api_name: "paymentOption"

      field :payment_status, -> { Payabli::Types::DeviceOrderPaymentStatus }, optional: false, nullable: false, api_name: "paymentStatus"

      field :invoice_id, -> { Integer }, optional: false, nullable: false, api_name: "invoiceId"

      field :invoice_number, -> { String }, optional: false, nullable: false, api_name: "invoiceNumber"

      field :paid_at, -> { String }, optional: false, nullable: true, api_name: "paidAt"

      field :method_, -> { String }, optional: false, nullable: true, api_name: "method"

      field :last_four, -> { String }, optional: false, nullable: true, api_name: "lastFour"

      field :transaction_id, -> { String }, optional: false, nullable: true, api_name: "transactionId"
    end
  end
end
