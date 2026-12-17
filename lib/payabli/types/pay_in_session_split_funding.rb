# frozen_string_literal: true

module Payabli
  module Types
    # One allocation of the payment's funds.
    class PayInSessionSplitFunding < Internal::Types::Model
      field :recipient_entry_point, -> { String }, optional: true, nullable: false, api_name: "recipientEntryPoint"

      field :account_id, -> { String }, optional: true, nullable: false, api_name: "accountId"

      field :description, -> { String }, optional: true, nullable: false

      field :amount, -> { Integer }, optional: true, nullable: false
    end
  end
end
