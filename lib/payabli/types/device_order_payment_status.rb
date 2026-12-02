# frozen_string_literal: true

module Payabli
  module Types
    module DeviceOrderPaymentStatus
      extend Payabli::Internal::Types::Enum

      PENDING = "Pending"
      PAID = "Paid"
      VOIDED = "Voided"
      REFUNDED = "Refunded"
    end
  end
end
