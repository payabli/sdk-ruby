# frozen_string_literal: true

module Payabli
  module Types
    # Response body for queries about device orders.
    class QueryDeviceOrderResponse < Internal::Types::Model
      field :summary, -> { Payabli::Types::QuerySummary }, optional: false, nullable: false, api_name: "Summary"

      field :records, -> { Internal::Types::Array[Payabli::Types::DeviceOrderQueryRecord] }, optional: false, nullable: false, api_name: "Records"
    end
  end
end
