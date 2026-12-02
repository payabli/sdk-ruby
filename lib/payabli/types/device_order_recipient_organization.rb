# frozen_string_literal: true

module Payabli
  module Types
    # An organization you can order devices for.
    class DeviceOrderRecipientOrganization < Internal::Types::Model
      field :id, -> { Integer }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :entry_name, -> { String }, optional: false, nullable: true, api_name: "entryName"

      field :parent_id, -> { Integer }, optional: false, nullable: false, api_name: "parentId"

      field :device_ordering_enabled, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "deviceOrderingEnabled"
    end
  end
end
