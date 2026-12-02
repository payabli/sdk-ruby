# frozen_string_literal: true

module Payabli
  module Types
    # One device order in a list.
    class DeviceOrderQueryRecord < Internal::Types::Model
      field :id, -> { Integer }, optional: false, nullable: false

      field :order_number, -> { String }, optional: false, nullable: false, api_name: "orderNumber"

      field :status, -> { Payabli::Types::DeviceOrderStatus }, optional: false, nullable: false

      field :order_date, -> { String }, optional: false, nullable: false, api_name: "orderDate"

      field :organization_id, -> { Integer }, optional: false, nullable: false, api_name: "organizationId"

      field :organization_name, -> { String }, optional: false, nullable: false, api_name: "organizationName"

      field :paypoint_id, -> { Integer }, optional: false, nullable: true, api_name: "paypointId"

      field :paypoint_name, -> { String }, optional: false, nullable: true, api_name: "paypointName"

      field :entry_name, -> { String }, optional: false, nullable: true, api_name: "entryName"

      field :units, -> { Integer }, optional: false, nullable: false

      field :device_summary, -> { String }, optional: false, nullable: false, api_name: "deviceSummary"

      field :device_subtotal, -> { Integer }, optional: false, nullable: false, api_name: "deviceSubtotal"

      field :shipping_total, -> { Integer }, optional: false, nullable: false, api_name: "shippingTotal"

      field :total, -> { Integer }, optional: false, nullable: false

      field :currency, -> { String }, optional: false, nullable: false

      field :payment_option, -> { Payabli::Types::DeviceOrderPaymentOption }, optional: false, nullable: false, api_name: "paymentOption"

      field :payment_status, -> { Payabli::Types::DeviceOrderPaymentStatus }, optional: false, nullable: false, api_name: "paymentStatus"

      field :paid_at, -> { String }, optional: false, nullable: true, api_name: "paidAt"

      field :invoice_number, -> { String }, optional: false, nullable: false, api_name: "invoiceNumber"

      field :bill_to, -> { String }, optional: false, nullable: false, api_name: "billTo"

      field :ship_to, -> { String }, optional: false, nullable: false, api_name: "shipTo"

      field :tracking_carrier, -> { String }, optional: false, nullable: true, api_name: "trackingCarrier"

      field :tracking_number, -> { String }, optional: false, nullable: true, api_name: "trackingNumber"

      field :expected_ship_at, -> { String }, optional: false, nullable: true, api_name: "expectedShipAt"

      field :dispatched_at, -> { String }, optional: false, nullable: true, api_name: "dispatchedAt"

      field :delivered_at, -> { String }, optional: false, nullable: true, api_name: "deliveredAt"

      field :created_by, -> { String }, optional: false, nullable: false, api_name: "createdBy"

      field :updated_by, -> { String }, optional: false, nullable: false, api_name: "updatedBy"

      field :updated_at, -> { String }, optional: false, nullable: false, api_name: "updatedAt"
    end
  end
end
