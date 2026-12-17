# frozen_string_literal: true

module Payabli
  module Types
    # Returned with `responseCode`. Describes the error.
    class UnauthorizedErrorBodyResponseData < Internal::Types::Model
      field :explanation, -> { String }, optional: true, nullable: false

      field :todo_action, -> { String }, optional: true, nullable: false, api_name: "todoAction"

      field :reference_id, -> { String }, optional: true, nullable: false, api_name: "referenceId"
    end
  end
end
