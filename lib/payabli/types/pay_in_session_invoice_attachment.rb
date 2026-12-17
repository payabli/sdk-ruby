# frozen_string_literal: true

module Payabli
  module Types
    # A file attached to the invoice. Provide the file as a URL in `furl` or as base64 content in `fContent`.
    class PayInSessionInvoiceAttachment < Internal::Types::Model
      field :ftype, -> { String }, optional: true, nullable: false

      field :filename, -> { String }, optional: true, nullable: false

      field :file_descriptor, -> { String }, optional: true, nullable: false, api_name: "fileDescriptor"

      field :furl, -> { String }, optional: true, nullable: false

      field :f_content, -> { String }, optional: true, nullable: false, api_name: "fContent"
    end
  end
end
