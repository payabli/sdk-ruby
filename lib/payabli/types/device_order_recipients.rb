# frozen_string_literal: true

module Payabli
  module Types
    # The organizations and paypoints you can order devices for.
    class DeviceOrderRecipients < Internal::Types::Model
      field :organizations, -> { Internal::Types::Array[Payabli::Types::DeviceOrderRecipientOrganization] }, optional: false, nullable: false

      field :paypoints, -> { Internal::Types::Array[Payabli::Types::DeviceOrderRecipientPaypoint] }, optional: false, nullable: false
    end
  end
end
