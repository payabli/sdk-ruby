# frozen_string_literal: true

module Payabli
  module Types
    # Body of a `401` response. Which fields it has depends on why the
    # request failed. A request with no credentials, or with an invalid or
    # expired OAuth access token, gets a `401` with no body.
    class UnauthorizedErrorBody < Internal::Types::Model
      field :explanation, -> { String }, optional: true, nullable: false

      field :todo_action, -> { String }, optional: true, nullable: false, api_name: "todoAction"

      field :reference_id, -> { String }, optional: true, nullable: false, api_name: "referenceId"

      field :response_code, -> { Integer }, optional: true, nullable: false, api_name: "responseCode"

      field :page_identifier, -> { String }, optional: true, nullable: false, api_name: "pageIdentifier"

      field :room_id, -> { Integer }, optional: true, nullable: false, api_name: "roomId"

      field :is_success, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isSuccess"

      field :response_text, -> { String }, optional: true, nullable: false, api_name: "responseText"

      field :response_data, -> { Payabli::Types::UnauthorizedErrorBodyResponseData }, optional: true, nullable: false, api_name: "responseData"
    end
  end
end
