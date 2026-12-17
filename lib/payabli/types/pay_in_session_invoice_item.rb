# frozen_string_literal: true

module Payabli
  module Types
    # One line item on the invoice.
    class PayInSessionInvoiceItem < Internal::Types::Model
      field :item_product_code, -> { String }, optional: true, nullable: false, api_name: "itemProductCode"

      field :item_product_name, -> { String }, optional: true, nullable: false, api_name: "itemProductName"

      field :item_description, -> { String }, optional: true, nullable: false, api_name: "itemDescription"

      field :item_commodity_code, -> { String }, optional: true, nullable: false, api_name: "itemCommodityCode"

      field :item_unit_of_measure, -> { String }, optional: true, nullable: false, api_name: "itemUnitOfMeasure"

      field :item_cost, -> { Integer }, optional: true, nullable: false, api_name: "itemCost"

      field :item_qty, -> { Integer }, optional: true, nullable: false, api_name: "itemQty"

      field :item_mode, -> { Integer }, optional: true, nullable: false, api_name: "itemMode"

      field :item_categories, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "itemCategories"

      field :item_total_amount, -> { Integer }, optional: true, nullable: false, api_name: "itemTotalAmount"

      field :item_tax_amount, -> { Integer }, optional: true, nullable: false, api_name: "itemTaxAmount"

      field :item_tax_rate, -> { Integer }, optional: true, nullable: false, api_name: "itemTaxRate"
    end
  end
end
