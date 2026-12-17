# frozen_string_literal: true

module Payabli
  module Bill
    class Client
      # @param client [Payabli::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Creates a bill in an entrypoint.
      #
      # @param request_options [Hash]
      # @param params [Payabli::Types::BillOutData]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :entry
      # @option params [String, nil] :idempotency_key
      #
      # @example
      #   client.bill.add_bill(
      #     entry: "8cfec329267",
      #     accounting_field_1: "MyInternalId",
      #     attachments: [{
      #       ftype: "pdf",
      #       filename: "my-doc.pdf",
      #       furl: "https://mysite.com/my-doc.pdf"
      #     }],
      #     bill_date: "2024-07-01",
      #     bill_items: [{
      #       item_product_code: "M-DEPOSIT",
      #       item_product_name: "Materials deposit",
      #       item_description: "Deposit for materials",
      #       item_commodity_code: "010",
      #       item_unit_of_measure: "SqFt",
      #       item_cost: 5,
      #       item_qty: 1,
      #       item_mode: 0,
      #       item_categories: ["deposits"],
      #       item_total_amount: 123,
      #       item_tax_amount: 7,
      #       item_tax_rate: 0.075
      #     }],
      #     bill_number: "ABC-123",
      #     comments: "Deposit for materials",
      #     due_date: "2024-07-01",
      #     end_date: "2024-07-01",
      #     frequency: "monthly",
      #     mode: 0,
      #     net_amount: 3762.87,
      #     status: 1,
      #     terms: "NET30",
      #     vendor: {
      #       vendor_number: "VEN-123"
      #     }
      #   )
      #
      # @return [Payabli::Types::BillResponse]
      def add_bill(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[entry]
        body_params = params.except(*path_param_names)

        headers = {}
        headers["idempotencyKey"] = params[:idempotency_key] if params[:idempotency_key]

        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }]).merge(headers)
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "Bill/single/#{URI.encode_uri_component(params[:entry].to_s)}",
          headers: headers,
          body: Payabli::Types::BillOutData.new(body_params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Payabli::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Payabli::Types::BillResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Retrieves a bill by ID from an entrypoint.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer] :id_bill
      #
      # @example
      #   client.bill.get_bill(id_bill: 285)
      #
      # @return [Payabli::Types::GetBillResponse]
      def get_bill(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "Bill/#{URI.encode_uri_component(params[:id_bill].to_s)}",
          headers: headers,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Payabli::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Payabli::Types::GetBillResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Updates a bill by ID. Only unpaid bills with an Active status can be updated.
      #
      # When the bill is a recurring bill (`mode` is `1`), changing its total amount (`totalAmount`), due date,
      # frequency, or end date also updates its autopay. Changing only `netAmount` doesn't change the autopay's amount.
      # A paused autopay stays paused. Other changes, such as comments, don't affect the autopay. A schedule change
      # needs a due date after today and an end date after the due date, or the request returns error `3211`. An end
      # date that isn't after today returns error `3408`.
      #
      # Changing `mode` has these effects:
      #
      # - Setting `mode` to `1` creates the bill's autopay and removes the bill's own vendor links. If the bill is part
      # of a vendor link that covers other payable bills, the request returns `400`. Delete that vendor link first.
      # - Setting `mode` to `0` deletes the bill's autopay. Canceling the bill by setting `status` to `-99` also deletes
      # it.
      #
      # You can't change the vendor of a recurring bill. Sending a different vendor returns `400`. To pay a different
      # vendor, delete the bill and create a new one.
      #
      # If the autopay can't be updated, the request returns an error and the bill isn't saved. See [Recurring
      # bills](/guides/pay-out-autopays-overview#recurring-bills).
      #
      # @param request_options [Hash]
      # @param params [Payabli::Types::BillOutData]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer] :id_bill
      #
      # @example
      #   client.bill.edit_bill(
      #     id_bill: 285,
      #     bill_date: "2025-07-01",
      #     net_amount: 3762.87
      #   )
      #
      # @return [Payabli::Types::EditBillResponse]
      def edit_bill(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[id_bill]
        body_params = params.except(*path_param_names)

        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PUT",
          path: "Bill/#{URI.encode_uri_component(params[:id_bill].to_s)}",
          headers: headers,
          body: Payabli::Types::BillOutData.new(body_params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Payabli::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Payabli::Types::EditBillResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deletes a bill by ID.
      #
      # When the bill is a recurring bill (`mode` is `1`), Payabli deletes its autopay first. If the autopay can't be
      # deleted, the bill isn't deleted either.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer] :id_bill
      #
      # @example
      #   client.bill.delete_bill(id_bill: 285)
      #
      # @return [Payabli::Types::BillResponse]
      def delete_bill(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "Bill/#{URI.encode_uri_component(params[:id_bill].to_s)}",
          headers: headers,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Payabli::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Payabli::Types::BillResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Retrieves a file attached to a bill, either as a binary file or as a Base64-encoded string.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer] :id_bill
      # @option params [String] :filename
      # @option params [Boolean, nil] :return_object
      #
      # @example
      #   client.bill.get_attached_from_bill(
      #     id_bill: 285,
      #     filename: "0_Bill.pdf",
      #     return_object: true
      #   )
      #
      # @return [Payabli::Types::FileContent]
      def get_attached_from_bill(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["returnObject"] = params[:return_object] if params.key?(:return_object)

        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "Bill/attachedFileFromBill/#{URI.encode_uri_component(params[:id_bill].to_s)}/#{URI.encode_uri_component(params[:filename].to_s)}",
          headers: headers,
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Payabli::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Payabli::Types::FileContent.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Delete a file attached to a bill.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer] :id_bill
      # @option params [String] :filename
      # @option params [Boolean, nil] :return_object
      #
      # @example
      #   client.bill.delete_attached_from_bill(
      #     id_bill: 285,
      #     filename: "0_Bill.pdf"
      #   )
      #
      # @return [Payabli::Types::BillResponse]
      def delete_attached_from_bill(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["returnObject"] = params[:return_object] if params.key?(:return_object)

        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "Bill/attachedFileFromBill/#{URI.encode_uri_component(params[:id_bill].to_s)}/#{URI.encode_uri_component(params[:filename].to_s)}",
          headers: headers,
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Payabli::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Payabli::Types::BillResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Send a bill to a user or list of users to approve.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer] :id_bill
      # @option params [Boolean, nil] :autocreate_user
      # @option params [String, nil] :idempotency_key
      #
      # @example
      #   client.bill.send_to_approval_bill(
      #     id_bill: 285,
      #     idempotency_key: "6B29FC40-CA47-1067-B31D-00DD010662DA",
      #     body: ["approver@example.com"]
      #   )
      #
      # @return [Payabli::Types::BillResponse]
      def send_to_approval_bill(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[id_bill]
        body_params = params.except(*path_param_names)

        query_param_names = %i[autocreate_user]
        query_params = {}
        query_params["autocreateUser"] = params[:autocreate_user] if params.key?(:autocreate_user)
        params = params.except(*query_param_names)

        headers = {}
        headers["idempotencyKey"] = params[:idempotency_key] if params[:idempotency_key]

        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }]).merge(headers)
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "Bill/approval/#{URI.encode_uri_component(params[:id_bill].to_s)}",
          headers: headers,
          query: query_params,
          body: body_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Payabli::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Payabli::Types::BillResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Modify the list of users the bill is sent to for approval.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer] :id_bill
      #
      # @example
      #   client.bill.modify_approval_bill(
      #     id_bill: 285,
      #     request: %w[approver1@example.com approver2@example.com]
      #   )
      #
      # @return [Payabli::Types::ModifyApprovalBillResponse]
      def modify_approval_bill(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[id_bill]
        body_params = params.except(*path_param_names)

        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PUT",
          path: "Bill/approval/#{URI.encode_uri_component(params[:id_bill].to_s)}",
          headers: headers,
          body: body_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Payabli::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Payabli::Types::ModifyApprovalBillResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Approve or disapprove a bill by ID.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer] :id_bill
      # @option params [String] :approved
      # @option params [String, nil] :email
      #
      # @example
      #   client.bill.set_approved_bill(
      #     id_bill: 285,
      #     approved: "true"
      #   )
      #
      # @return [Payabli::Types::SetApprovedBillResponse]
      def set_approved_bill(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["email"] = params[:email] if params.key?(:email)

        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "Bill/approval/#{URI.encode_uri_component(params[:id_bill].to_s)}/#{URI.encode_uri_component(params[:approved].to_s)}",
          headers: headers,
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Payabli::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Payabli::Types::SetApprovedBillResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Retrieve a list of bills for an entrypoint. Use filters to limit results. Include the `exportFormat` query
      # parameter to return the results as a file instead of a JSON response.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :entry
      # @option params [Payabli::Types::ExportFormat, nil] :export_format
      # @option params [Integer, nil] :from_record
      # @option params [Integer, nil] :limit_record
      # @option params [Hash[String, String, nil], nil] :parameters
      # @option params [String, nil] :sort_by
      #
      # @example
      #   client.bill.list_bills(
      #     entry: "8cfec329267",
      #     from_record: 251,
      #     limit_record: 0,
      #     sort_by: "desc(field_name)"
      #   )
      #
      # @return [Payabli::Types::BillQueryResponse]
      def list_bills(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["exportFormat"] = params[:export_format] if params.key?(:export_format)
        query_params["fromRecord"] = params[:from_record] if params.key?(:from_record)
        query_params["limitRecord"] = params[:limit_record] if params.key?(:limit_record)
        query_params["parameters"] = params[:parameters] if params.key?(:parameters)
        query_params["sortBy"] = params[:sort_by] if params.key?(:sort_by)

        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "Query/bills/#{URI.encode_uri_component(params[:entry].to_s)}",
          headers: headers,
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Payabli::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Payabli::Types::BillQueryResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Retrieve a list of bills for an organization. Use filters to limit results. Include the `exportFormat` query
      # parameter to return the results as a file instead of a JSON response.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer] :org_id
      # @option params [Payabli::Types::ExportFormat, nil] :export_format
      # @option params [Integer, nil] :from_record
      # @option params [Integer, nil] :limit_record
      # @option params [Hash[String, String, nil], nil] :parameters
      # @option params [String, nil] :sort_by
      #
      # @example
      #   client.bill.list_bills_org(
      #     org_id: 900123,
      #     from_record: 251,
      #     limit_record: 0,
      #     sort_by: "desc(field_name)"
      #   )
      #
      # @return [Payabli::Types::BillQueryResponse]
      def list_bills_org(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["exportFormat"] = params[:export_format] if params.key?(:export_format)
        query_params["fromRecord"] = params[:from_record] if params.key?(:from_record)
        query_params["limitRecord"] = params[:limit_record] if params.key?(:limit_record)
        query_params["parameters"] = params[:parameters] if params.key?(:parameters)
        query_params["sortBy"] = params[:sort_by] if params.key?(:sort_by)

        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "Query/bills/org/#{URI.encode_uri_component(params[:org_id].to_s)}",
          headers: headers,
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Payabli::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Payabli::Types::BillQueryResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
