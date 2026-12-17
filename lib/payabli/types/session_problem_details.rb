# frozen_string_literal: true

module Payabli
  module Types
    # Problem details for a request that failed authentication or authorization, following RFC 7807.
    class SessionProblemDetails < Internal::Types::Model
      field :type, -> { String }, optional: true, nullable: false

      field :title, -> { String }, optional: true, nullable: false

      field :status, -> { Integer }, optional: true, nullable: false

      field :detail, -> { String }, optional: true, nullable: false

      field :instance, -> { String }, optional: true, nullable: false
    end
  end
end
