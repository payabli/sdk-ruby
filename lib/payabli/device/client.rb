# frozen_string_literal: true

module Payabli
  module Device
    class Client
      # @param client [Payabli::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Generates a one-time, 6-digit verification code for activating a
      # semi-integrated card-present device in a paypoint. This endpoint is
      # for AXIUM devices only. After calling this endpoint, an operator
      # enters the returned code on the device's terminal, along with a
      # device name, to register the device to the paypoint resolved from
      # `{entry}`.
      #
      # A code expires 5 minutes after it's issued. A paypoint can have several
      # codes active at once — for example, when activating a batch of devices —
      # and a code binds to whichever device enters it first.
      #
      # Authenticate with an OAuth2 bearer token that has the `device_registry` scope.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :entry
      #
      # @example
      #   client.device.challenge(entry: "8cfec329267")
      #
      # @return [Payabli::Types::DeviceChallengeResponse]
      def challenge(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "Device/challenge/#{URI.encode_uri_component(params[:entry].to_s)}",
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
          Payabli::Types::DeviceChallengeResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Deactivates or activates a semi-integrated or standalone device that
      # Payabli manages, such as an AXIUM device. Set `deviceStatus` to `0` to
      # deactivate the device, or to `1` to activate it again.
      #
      # A deactivated device keeps its registration and history, but it refuses
      # new sales and authorizations with error `E7070`. You can deactivate a
      # device that's `Active` or `Pending`, and activate a device that's
      # `Inactive`. Any other change returns `409`.
      #
      # To remove a device from its paypoint for good, unregister it instead.
      # See [Manage AXIUM devices](/guides/pay-in-developer-devices-axium-manage).
      #
      # Requires one of the `device_operation`, `device_update`, or
      # `pos_create` permissions.
      #
      # @param request_options [Hash]
      # @param params [Payabli::Device::Types::DeviceStatusRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :entry
      # @option params [String] :device_id
      #
      # @example
      #   client.device.update_status(
      #     entry: "8cfec329267",
      #     device_id: "499585-389fj484-3jcj8hj3",
      #     device_status: 0
      #   )
      #
      # @return [Payabli::Types::DeviceLifecycleResponse]
      def update_status(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        request_data = Payabli::Device::Types::DeviceStatusRequest.new(params).to_h
        non_body_param_names = %w[entry deviceId]
        body = request_data.except(*non_body_param_names)

        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PATCH",
          path: "Device/status/#{URI.encode_uri_component(params[:entry].to_s)}/#{URI.encode_uri_component(params[:device_id].to_s)}",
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
          Payabli::Types::DeviceLifecycleResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Starts unregistering a semi-integrated or standalone device that
      # Payabli manages, such as an AXIUM device. You can unregister a device
      # that's `Active` or `Inactive`.
      #
      # Payabli sends the unregister command to the device and moves it to
      # `Unregistering` (`4`). The device can't take payments from this point.
      # When the device next connects and confirms, it moves to `Unregistered`
      # (`5`). If the device will never connect again, for example because it's
      # lost, use
      # [Force unregister a device](/developers/api-reference/device/force-unregister-device)
      # to move it to `Unregistered`.
      #
      # You can't undo an unregistration. To use the device again, register it
      # with a new activation code. Payabli adds it as a new device with a new
      # `deviceId`.
      #
      # Sending this request for a device that's already `Unregistering` or
      # `Unregistered` changes nothing and returns `200` with the device's
      # current status.
      #
      # Requires one of the `device_delete` or `pos_delete` permissions.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :entry
      # @option params [String] :device_id
      #
      # @example
      #   client.device.unregister(
      #     entry: "8cfec329267",
      #     device_id: "499585-389fj484-3jcj8hj3"
      #   )
      #
      # @return [Payabli::Types::DeviceLifecycleResponse]
      def unregister(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "Device/unregister/#{URI.encode_uri_component(params[:entry].to_s)}/#{URI.encode_uri_component(params[:device_id].to_s)}",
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
          Payabli::Types::DeviceLifecycleResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end

      # Finishes unregistering a device that's stuck in `Unregistering` (`4`)
      # without waiting for the device to confirm. Use it only for a device you
      # no longer have, for example because it's lost. The device moves to
      # `Unregistered` (`5`), and its credentials are revoked right away. The
      # device can't be activated again, the same as after a normal
      # unregistration. To use it again, register it with a new activation
      # code. If you still have the device, keep it connected so it can confirm
      # the unregistration instead.
      #
      # Start the unregistration with
      # [Unregister a device](/developers/api-reference/device/unregister-device)
      # first. A device in any other status returns `409`.
      #
      # Requires one of the `device_delete` or `pos_delete` permissions.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :entry
      # @option params [String] :device_id
      #
      # @example
      #   client.device.force_unregister(
      #     entry: "8cfec329267",
      #     device_id: "499585-389fj484-3jcj8hj3"
      #   )
      #
      # @return [Payabli::Types::DeviceLifecycleResponse]
      def force_unregister(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }, { "APIKeyAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "Device/unregister/force/#{URI.encode_uri_component(params[:entry].to_s)}/#{URI.encode_uri_component(params[:device_id].to_s)}",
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
          Payabli::Types::DeviceLifecycleResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
