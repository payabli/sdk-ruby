# frozen_string_literal: true

module Payabli
  module Types
    # A single error that occurred while initializing the session.
    class SessionInitErrorDetail < Internal::Types::Model
      field :code, -> { String }, optional: true, nullable: false

      field :description, -> { String }, optional: true, nullable: false
    end
  end
end
