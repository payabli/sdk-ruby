# frozen_string_literal: true

module Payabli
  module DeviceOrder
    module Types
      class CancelDeviceOrderRequest < Internal::Types::Model
        field :order_number, -> { String }, optional: false, nullable: false, api_name: "orderNumber"

        field :reason, -> { String }, optional: true, nullable: false
      end
    end
  end
end
