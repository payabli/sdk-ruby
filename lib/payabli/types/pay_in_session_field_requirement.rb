# frozen_string_literal: true

module Payabli
  module Types
    module PayInSessionFieldRequirement
      extend Payabli::Internal::Types::Enum

      REQUIRED = "required"
      OPTIONAL = "optional"
      HIDDEN = "hidden"
    end
  end
end
