# frozen_string_literal: true

module Payabli
  module Types
    # A line-item category for the payment.
    class PayInSessionPaymentCategory < Internal::Types::Model
      field :label, -> { String }, optional: true, nullable: false

      field :description, -> { String }, optional: true, nullable: false

      field :amount, -> { Integer }, optional: true, nullable: false

      field :qty, -> { Integer }, optional: true, nullable: false
    end
  end
end
