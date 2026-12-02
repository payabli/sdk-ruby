# frozen_string_literal: true

module Payabli
  module Types
    # One carrier tracking scan.
    class DeviceOrderTrackingEvent < Internal::Types::Model
      field :event_date, -> { String }, optional: false, nullable: true, api_name: "eventDate"

      field :location, -> { String }, optional: false, nullable: true

      field :description, -> { String }, optional: false, nullable: true
    end
  end
end
