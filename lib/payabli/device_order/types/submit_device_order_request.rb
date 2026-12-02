# frozen_string_literal: true

module Payabli
  module DeviceOrder
    module Types
      class SubmitDeviceOrderRequest < Internal::Types::Model
        field :idempotency_key, -> { String }, optional: false, nullable: false, api_name: "Idempotency-Key"

        field :organization_id, -> { Integer }, optional: true, nullable: false, api_name: "organizationId"

        field :entry_name, -> { String }, optional: true, nullable: false, api_name: "entryName"

        field :lines, -> { Internal::Types::Array[Payabli::Types::DeviceOrderLine] }, optional: false, nullable: false

        field :bill_to, -> { Payabli::Types::DeviceOrderAddress }, optional: false, nullable: false, api_name: "billTo"

        field :ship_to, -> { Payabli::Types::DeviceOrderAddress }, optional: false, nullable: false, api_name: "shipTo"

        field :contact_name, -> { String }, optional: true, nullable: false, api_name: "contactName"

        field :contact_email, -> { String }, optional: false, nullable: false, api_name: "contactEmail"

        field :contact_phone, -> { String }, optional: true, nullable: false, api_name: "contactPhone"

        field :payment_option, -> { Payabli::Types::DeviceOrderPaymentOption }, optional: true, nullable: false, api_name: "paymentOption"

        field :terms_accepted, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "termsAccepted"

        field :pay_inline, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "payInline"
      end
    end
  end
end
