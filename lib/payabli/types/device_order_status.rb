# frozen_string_literal: true

module Payabli
  module Types
    module DeviceOrderStatus
      extend Payabli::Internal::Types::Enum

      PLACED = "Placed"
      PAID = "Paid"
      INITIATED = "Initiated"
      DISPATCHED = "Dispatched"
      DELIVERED = "Delivered"
      CANCELED = "Canceled"
    end
  end
end
