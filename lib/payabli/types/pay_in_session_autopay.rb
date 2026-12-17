# frozen_string_literal: true

module Payabli
  module Types
    # The recurring payment schedule. Required for `autopay`, and not allowed
    # for other operations.
    class PayInSessionAutopay < Internal::Types::Model
      field :frequency, -> { Payabli::Types::PayInSessionAutopayFrequency }, optional: false, nullable: false

      field :start_date, -> { String }, optional: false, nullable: false, api_name: "startDate"

      field :end_date, -> { String }, optional: true, nullable: false, api_name: "endDate"

      field :until_cancel, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "untilCancel"
    end
  end
end
