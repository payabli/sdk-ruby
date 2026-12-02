# frozen_string_literal: true

module Payabli
  module Types
    # A device order.
    class DeviceOrder < Internal::Types::Model
      field :id, -> { Integer }, optional: false, nullable: false

      field :order_number, -> { String }, optional: false, nullable: false, api_name: "orderNumber"

      field :status, -> { Payabli::Types::DeviceOrderStatus }, optional: false, nullable: false

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :created_by, -> { String }, optional: false, nullable: false, api_name: "createdBy"

      field :updated_at, -> { String }, optional: false, nullable: false, api_name: "updatedAt"

      field :updated_by, -> { String }, optional: false, nullable: false, api_name: "updatedBy"

      field :organization_id, -> { Integer }, optional: false, nullable: false, api_name: "organizationId"

      field :organization_name, -> { String }, optional: false, nullable: false, api_name: "organizationName"

      field :paypoint_id, -> { Integer }, optional: false, nullable: true, api_name: "paypointId"

      field :paypoint_name, -> { String }, optional: false, nullable: true, api_name: "paypointName"

      field :entry_name, -> { String }, optional: false, nullable: true, api_name: "entryName"

      field :device_subtotal, -> { Integer }, optional: false, nullable: false, api_name: "deviceSubtotal"

      field :shipping_total, -> { Integer }, optional: false, nullable: false, api_name: "shippingTotal"

      field :total, -> { Integer }, optional: false, nullable: false

      field :currency, -> { String }, optional: false, nullable: false

      field :bill_to, -> { Payabli::Types::DeviceOrderAddressDetail }, optional: false, nullable: false, api_name: "billTo"

      field :ship_to, -> { Payabli::Types::DeviceOrderAddressDetail }, optional: false, nullable: false, api_name: "shipTo"

      field :contact_name, -> { String }, optional: false, nullable: true, api_name: "contactName"

      field :contact_email, -> { String }, optional: false, nullable: false, api_name: "contactEmail"

      field :contact_phone, -> { String }, optional: false, nullable: true, api_name: "contactPhone"

      field :payment, -> { Payabli::Types::DeviceOrderPayment }, optional: false, nullable: false

      field :shipment, -> { Payabli::Types::DeviceOrderShipment }, optional: false, nullable: false

      field :lines, -> { Internal::Types::Array[Payabli::Types::DeviceOrderLineDetail] }, optional: false, nullable: false

      field :history, -> { Internal::Types::Array[Payabli::Types::DeviceOrderHistoryEvent] }, optional: false, nullable: false

      field :allowed_next_states, -> { Internal::Types::Array[Payabli::Types::DeviceOrderStatus] }, optional: false, nullable: false, api_name: "allowedNextStates"

      field :terms_accepted_at, -> { String }, optional: false, nullable: false, api_name: "termsAcceptedAt"
    end
  end
end
