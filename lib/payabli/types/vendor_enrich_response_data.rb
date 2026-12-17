# frozen_string_literal: true

module Payabli
  module Types
    # Enrichment result details.
    class VendorEnrichResponseData < Internal::Types::Model
      field :enrichment_id, -> { String }, optional: true, nullable: false, api_name: "enrichmentId"

      field :status, -> { String }, optional: true, nullable: false

      field :stages_triggered, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "stagesTriggered"

      field :vendor_payout_ready, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "vendorPayoutReady"

      field :enrichment_data, -> { Payabli::Types::VendorEnrichmentData }, optional: true, nullable: false, api_name: "enrichmentData"

      field :fields_updated, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "fieldsUpdated"

      field :fields_skipped, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "fieldsSkipped"
    end
  end
end
