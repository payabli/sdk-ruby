# frozen_string_literal: true

module Payabli
  module Types
    # Bank account options. Applies to `pay` and `tokenize` when `methods`
    # includes `ach`. Not available for `auth` or `autopay`.
    class PayInSessionAch < Internal::Types::Model
      field :allowed_account_types, -> { Internal::Types::Array[Payabli::Types::PayInSessionAchAllowedAccountTypesItem] }, optional: true, nullable: false, api_name: "allowedAccountTypes"

      field :confirm_account_number, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "confirmAccountNumber"

      field :confirm_routing_number, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "confirmRoutingNumber"

      field :validation, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :same_day, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "sameDay"
    end
  end
end
