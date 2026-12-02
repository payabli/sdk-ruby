# frozen_string_literal: true

module Payabli
  module DeviceOrder
    class Client
      # @param client [Payabli::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Checks whether device ordering is enabled for an organization or
      # paypoint. Call this first, and hide device ordering from your users
      # when `enabled` is `false`.
      #
      # This endpoint always returns `200`. If you aren't authorized for the
      # entry, it returns `false`, so you can't use it to check whether an
      # entry exists.
      #
      # This endpoint requires one of the `deviceorder_read` or `pos_read` permissions.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Payabli::Types::Entry] :entry
      #
      # @example
      #   client.device_order.get_device_ordering_enabled(entry: "8cfec329267")
      #
      # @return [Payabli::Types::DeviceOrderEnabledResponse]
      def get_device_ordering_enabled(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "DeviceOrder/enabled/#{URI.encode_uri_component(params[:entry].to_s)}",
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
          Payabli::Types::DeviceOrderEnabledResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Returns the devices you can order, the available payment options, the
      # shipping carriers Payabli uses, and the URL of the terms the buyer must
      # accept before you submit an order.
      #
      # This endpoint requires the `deviceorder_read` permission.
      #
      # @param request_options [Hash]
      # @param _params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.device_order.get_device_order_catalog
      #
      # @return [Payabli::Types::DeviceOrderCatalogResponse]
      def get_device_order_catalog(request_options: {}, **_params)
        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "DeviceOrder/catalog",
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
          Payabli::Types::DeviceOrderCatalogResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Returns the organizations and paypoints you can order devices for.
      # Partners see their own organizations and everything beneath them.
      #
      # This endpoint requires the `deviceorder_read` permission.
      #
      # @param request_options [Hash]
      # @param _params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      #
      # @example
      #   client.device_order.get_device_order_recipients
      #
      # @return [Payabli::Types::DeviceOrderRecipientsResponse]
      def get_device_order_recipients(request_options: {}, **_params)
        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "DeviceOrder/recipients",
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
          Payabli::Types::DeviceOrderRecipientsResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Places a device order. Payabli prices every line from the device
      # catalog, so the request carries no amounts and no card data.
      #
      # After you place the order, its `payment.paymentStatus` is `Pending`.
      # Collect the card with the embedded component and pay for the order
      # with `POST /DeviceOrder/{orderNumber}/pay`.
      #
      # This endpoint requires an `Idempotency-Key` header. If you send the
      # same key again, Payabli returns the original order instead of creating
      # a new one.
      #
      # This endpoint requires the `deviceorder_create` permission.
      #
      # @param request_options [Hash]
      # @param params [Payabli::DeviceOrder::Types::SubmitDeviceOrderRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :idempotency_key
      #
      # @example
      #   client.device_order.submit_device_order(
      #     idempotency_key: "a3f1c9e2-order-2026-10-16",
      #     entry_name: "8cfec329267",
      #     lines: [{
      #       device_profile_id: 67,
      #       quantity: 1
      #     }],
      #     bill_to: {
      #       line_1: "123 Main St",
      #       city: "Austin",
      #       state: "TX",
      #       zip: "78701",
      #       country: "US"
      #     },
      #     ship_to: {
      #       line_1: "123 Main St",
      #       city: "Austin",
      #       state: "TX",
      #       zip: "78701",
      #       country: "US"
      #     },
      #     contact_name: "Jordan Smith",
      #     contact_email: "jordan.smith@example.com",
      #     contact_phone: "5555550100",
      #     payment_option: "PayNow",
      #     terms_accepted: true,
      #     pay_inline: true
      #   )
      #
      # @return [Payabli::Types::DeviceOrderResponse]
      def submit_device_order(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        request_data = Payabli::DeviceOrder::Types::SubmitDeviceOrderRequest.new(params).to_h
        non_body_param_names = %w[Idempotency-Key]
        body = request_data.except(*non_body_param_names)

        headers = {}
        headers["Idempotency-Key"] = params[:idempotency_key] if params[:idempotency_key]

        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }]).merge(headers)
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "DeviceOrder",
          headers: headers,
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Payabli::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Payabli::Types::DeviceOrderResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Returns a device order, including its lines, payment details,
      # shipment tracking, and history.
      #
      # Every order response includes `allowedNextStates`, the statuses you can
      # move the order to from its current status. Use it to decide what to
      # show your users, instead of building the order lifecycle into your code.
      #
      # This endpoint requires the `deviceorder_read` permission.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :order_number
      #
      # @example
      #   client.device_order.get_device_order(order_number: "DO-000035")
      #
      # @return [Payabli::Types::DeviceOrderResponse]
      def get_device_order(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "DeviceOrder/#{URI.encode_uri_component(params[:order_number].to_s)}",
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
          Payabli::Types::DeviceOrderResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Pays a `PayNow` order by card. First, load the embedded component with
      # your own public token and `temporaryToken: true` to collect the card.
      # Then send the temporary token ID it returns as `storedMethodId`. This
      # endpoint accepts cards only.
      #
      # A temporary token can be used only once, even when the card is
      # declined. If the card is declined, this endpoint returns `402` and the
      # order isn't affected. Tokenize the card again and call this endpoint
      # with the new ID. Don't place the order again.
      #
      # This endpoint requires the `deviceorder_create` permission.
      #
      # @param request_options [Hash]
      # @param params [Payabli::DeviceOrder::Types::PayDeviceOrderRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :order_number
      #
      # @example
      #   client.device_order.pay_device_order(
      #     order_number: "DO-000035",
      #     stored_method_id: "5084e643-a817-438c-adce-aed156326aae-854468"
      #   )
      #
      # @return [Payabli::Types::DeviceOrderResponse]
      def pay_device_order(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        request_data = Payabli::DeviceOrder::Types::PayDeviceOrderRequest.new(params).to_h
        non_body_param_names = %w[orderNumber]
        body = request_data.except(*non_body_param_names)

        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "DeviceOrder/#{URI.encode_uri_component(params[:order_number].to_s)}/pay",
          headers: headers,
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Payabli::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Payabli::Types::DeviceOrderResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Cancels a device order that's still `Placed`, meaning it isn't paid
      # yet. For any other status, this endpoint returns `409`.
      #
      # To cancel an order that's already paid, contact Payabli. Payabli
      # reverses the charge before it cancels a paid order. If Payabli can't
      # reverse the charge, the order stays `Paid`.
      #
      # This endpoint requires the `deviceorder_update` permission.
      #
      # @param request_options [Hash]
      # @param params [Payabli::DeviceOrder::Types::CancelDeviceOrderRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :order_number
      #
      # @example
      #   client.device_order.cancel_device_order(
      #     order_number: "DO-000036",
      #     reason: "Ordered the wrong device"
      #   )
      #
      # @return [Payabli::Types::DeviceOrderResponse]
      def cancel_device_order(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        request_data = Payabli::DeviceOrder::Types::CancelDeviceOrderRequest.new(params).to_h
        non_body_param_names = %w[orderNumber]
        body = request_data.except(*non_body_param_names)

        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "DeviceOrder/#{URI.encode_uri_component(params[:order_number].to_s)}/cancel",
          headers: headers,
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Payabli::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Payabli::Types::DeviceOrderResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
