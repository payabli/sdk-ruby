# frozen_string_literal: true

module Payabli
  module DeviceOrder
    module Types
      class PayDeviceOrderRequest < Internal::Types::Model
        field :order_number, -> { String }, optional: false, nullable: false, api_name: "orderNumber"

        field :stored_method_id, -> { String }, optional: false, nullable: false, api_name: "storedMethodId"
      end
    end
  end
end
