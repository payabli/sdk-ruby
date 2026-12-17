# frozen_string_literal: true

module Payabli
  module Types
    # An invoice to associate with the payment. Applies to `pay`, `auth`, and
    # `autopay`. Not allowed for `tokenize`. Every field is optional, and an
    # empty object is allowed.
    class PayInSessionInvoiceData < Internal::Types::Model
      field :invoice_number, -> { String }, optional: true, nullable: false, api_name: "invoiceNumber"

      field :invoice_date, -> { String }, optional: true, nullable: false, api_name: "invoiceDate"

      field :invoice_due_date, -> { String }, optional: true, nullable: false, api_name: "invoiceDueDate"

      field :invoice_end_date, -> { String }, optional: true, nullable: false, api_name: "invoiceEndDate"

      field :invoice_status, -> { Integer }, optional: true, nullable: false, api_name: "invoiceStatus"

      field :invoice_type, -> { Integer }, optional: true, nullable: false, api_name: "invoiceType"

      field :frequency, -> { String }, optional: true, nullable: false

      field :payment_terms, -> { String }, optional: true, nullable: false, api_name: "paymentTerms"

      field :terms_conditions, -> { String }, optional: true, nullable: false, api_name: "termsConditions"

      field :notes, -> { String }, optional: true, nullable: false

      field :tax, -> { Integer }, optional: true, nullable: false

      field :discount, -> { Integer }, optional: true, nullable: false

      field :invoice_amount, -> { Integer }, optional: true, nullable: false, api_name: "invoiceAmount"

      field :freight_amount, -> { Integer }, optional: true, nullable: false, api_name: "freightAmount"

      field :duty_amount, -> { Integer }, optional: true, nullable: false, api_name: "dutyAmount"

      field :purchase_order, -> { String }, optional: true, nullable: false, api_name: "purchaseOrder"

      field :first_name, -> { String }, optional: true, nullable: false, api_name: "firstName"

      field :last_name, -> { String }, optional: true, nullable: false, api_name: "lastName"

      field :company, -> { String }, optional: true, nullable: false

      field :shipping_address_1, -> { String }, optional: true, nullable: false, api_name: "shippingAddress1"

      field :shipping_address_2, -> { String }, optional: true, nullable: false, api_name: "shippingAddress2"

      field :shipping_city, -> { String }, optional: true, nullable: false, api_name: "shippingCity"

      field :shipping_state, -> { String }, optional: true, nullable: false, api_name: "shippingState"

      field :shipping_zip, -> { String }, optional: true, nullable: false, api_name: "shippingZip"

      field :shipping_country, -> { String }, optional: true, nullable: false, api_name: "shippingCountry"

      field :shipping_email, -> { String }, optional: true, nullable: false, api_name: "shippingEmail"

      field :shipping_phone, -> { String }, optional: true, nullable: false, api_name: "shippingPhone"

      field :shipping_from_zip, -> { String }, optional: true, nullable: false, api_name: "shippingFromZip"

      field :summary_commodity_code, -> { String }, optional: true, nullable: false, api_name: "summaryCommodityCode"

      field :items, -> { Internal::Types::Array[Payabli::Types::PayInSessionInvoiceItem] }, optional: true, nullable: false

      field :attachments, -> { Internal::Types::Array[Payabli::Types::PayInSessionInvoiceAttachment] }, optional: true, nullable: false

      field :additional_data, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: false, api_name: "additionalData"
    end
  end
end
