# frozen_string_literal: true

module Payabli
  module Types
    # A paypoint you can order devices for.
    class DeviceOrderRecipientPaypoint < Internal::Types::Model
      field :id, -> { Integer }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :entry_name, -> { String }, optional: false, nullable: true, api_name: "entryName"

      field :organization_id, -> { Integer }, optional: false, nullable: false, api_name: "organizationId"
    end
  end
end
