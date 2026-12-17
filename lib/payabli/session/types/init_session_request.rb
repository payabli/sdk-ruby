# frozen_string_literal: true

module Payabli
  module Session
    module Types
      class InitSessionRequest < Internal::Types::Model
        field :entry, -> { String }, optional: false, nullable: false

        field :components, -> { Internal::Types::Array[Payabli::Types::SessionComponent] }, optional: false, nullable: false

        field :entry_point, -> { String }, optional: false, nullable: false, api_name: "entryPoint"

        field :allowed_parent_origins, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "allowedParentOrigins"

        field :theme, -> { Payabli::Types::SessionTheme }, optional: true, nullable: false

        field :metadata, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: false
      end
    end
  end
end
