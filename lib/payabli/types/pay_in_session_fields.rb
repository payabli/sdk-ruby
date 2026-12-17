# frozen_string_literal: true

module Payabli
  module Types
    # Which payment fields the component shows, for each offered method. Each
    # field is `required` by default. Configure only the methods you offer.
    # Not available for `autopay`.
    class PayInSessionFields < Internal::Types::Model
      field :card, -> { Payabli::Types::PayInSessionFieldsCard }, optional: true, nullable: false

      field :ach, -> { Payabli::Types::PayInSessionFieldsAch }, optional: true, nullable: false

      field :check, -> { Payabli::Types::PayInSessionFieldsCheck }, optional: true, nullable: false
    end
  end
end
