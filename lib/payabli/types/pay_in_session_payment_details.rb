# frozen_string_literal: true

module Payabli
  module Types
    # The payment amount and details. Required for `pay`, `auth`, and
    # `autopay`. Not allowed for `tokenize`.
    class PayInSessionPaymentDetails < Internal::Types::Model
      field :total_amount, -> { Integer }, optional: false, nullable: false, api_name: "totalAmount"

      field :service_fee, -> { Integer }, optional: true, nullable: false, api_name: "serviceFee"

      field :currency, -> { Payabli::Types::PayInSessionPaymentDetailsCurrency }, optional: true, nullable: false

      field :check_number, -> { String }, optional: true, nullable: false, api_name: "checkNumber"

      field :check_unique_id, -> { String }, optional: true, nullable: false, api_name: "checkUniqueId"

      field :order_description, -> { String }, optional: true, nullable: false, api_name: "orderDescription"

      field :order_id, -> { String }, optional: true, nullable: false, api_name: "orderId"

      field :order_id_alternative, -> { String }, optional: true, nullable: false, api_name: "orderIdAlternative"

      field :payment_description, -> { String }, optional: true, nullable: false, api_name: "paymentDescription"

      field :settlement_descriptor, -> { String }, optional: true, nullable: false, api_name: "settlementDescriptor"

      field :group_number, -> { String }, optional: true, nullable: false, api_name: "groupNumber"

      field :unbundled, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :categories, -> { Internal::Types::Array[Payabli::Types::PayInSessionPaymentCategory] }, optional: true, nullable: false

      field :split_funding, -> { Internal::Types::Array[Payabli::Types::PayInSessionSplitFunding] }, optional: true, nullable: false, api_name: "splitFunding"
    end
  end
end
