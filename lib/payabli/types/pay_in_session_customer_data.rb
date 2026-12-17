# frozen_string_literal: true

module Payabli
  module Types
    # The customer the payment is for. The component doesn't accept customer
    # details from the browser, so pass them here. Required for `pay`, `auth`,
    # `autopay`, and `tokenize` with `customerMode` set to `customer`. Not
    # allowed for `tokenize` with `customerMode` set to `anonymous`. Every
    # field is optional, and an empty object is allowed when you create the
    # session. Include the fields that your paypoint uses to identify
    # customers, such as `customerNumber`. If one is missing, the payment
    # fails when the customer submits it.
    class PayInSessionCustomerData < Internal::Types::Model
      field :customer_id, -> { Integer }, optional: true, nullable: false, api_name: "customerId"

      field :customer_status, -> { Integer }, optional: true, nullable: false, api_name: "customerStatus"

      field :first_name, -> { String }, optional: true, nullable: false, api_name: "firstName"

      field :last_name, -> { String }, optional: true, nullable: false, api_name: "lastName"

      field :company, -> { String }, optional: true, nullable: false

      field :customer_number, -> { String }, optional: true, nullable: false, api_name: "customerNumber"

      field :billing_address_1, -> { String }, optional: true, nullable: false, api_name: "billingAddress1"

      field :billing_address_2, -> { String }, optional: true, nullable: false, api_name: "billingAddress2"

      field :billing_city, -> { String }, optional: true, nullable: false, api_name: "billingCity"

      field :billing_state, -> { String }, optional: true, nullable: false, api_name: "billingState"

      field :billing_zip, -> { String }, optional: true, nullable: false, api_name: "billingZip"

      field :billing_country, -> { String }, optional: true, nullable: false, api_name: "billingCountry"

      field :billing_phone, -> { String }, optional: true, nullable: false, api_name: "billingPhone"

      field :billing_email, -> { String }, optional: true, nullable: false, api_name: "billingEmail"

      field :shipping_address_1, -> { String }, optional: true, nullable: false, api_name: "shippingAddress1"

      field :shipping_address_2, -> { String }, optional: true, nullable: false, api_name: "shippingAddress2"

      field :shipping_city, -> { String }, optional: true, nullable: false, api_name: "shippingCity"

      field :shipping_state, -> { String }, optional: true, nullable: false, api_name: "shippingState"

      field :shipping_zip, -> { String }, optional: true, nullable: false, api_name: "shippingZip"

      field :shipping_country, -> { String }, optional: true, nullable: false, api_name: "shippingCountry"

      field :additional_data, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: false, api_name: "additionalData"

      field :identifier_fields, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "identifierFields"
    end
  end
end
