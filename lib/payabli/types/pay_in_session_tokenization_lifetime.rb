# frozen_string_literal: true

module Payabli
  module Types
    module PayInSessionTokenizationLifetime
      extend Payabli::Internal::Types::Enum

      TEMPORARY = "temporary"
      PERMANENT = "permanent"
    end
  end
end
