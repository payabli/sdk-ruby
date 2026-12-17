# frozen_string_literal: true

module Payabli
  module Types
    # Problem details for a request body that couldn't be read, such as one
    # with an unknown field or a value of the wrong type. Follows RFC 9110.
    class SessionValidationProblem < Internal::Types::Model
      field :type, -> { String }, optional: true, nullable: false

      field :title, -> { String }, optional: true, nullable: false

      field :status, -> { Integer }, optional: true, nullable: false

      field :errors, -> { Internal::Types::Hash[String, Internal::Types::Array[String]] }, optional: true, nullable: false

      field :trace_id, -> { String }, optional: true, nullable: false, api_name: "traceId"
    end
  end
end
