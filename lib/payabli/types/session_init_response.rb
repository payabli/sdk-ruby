# frozen_string_literal: true

module Payabli
  module Types
    # Response envelope for session initialization.
    class SessionInitResponse < Internal::Types::Model
      field :success, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :message, -> { String }, optional: true, nullable: false

      field :errors, -> { Internal::Types::Array[Payabli::Types::SessionInitErrorDetail] }, optional: true, nullable: false

      field :data, -> { Internal::Types::Hash[String, Object] }, optional: true, nullable: false
    end
  end
end
