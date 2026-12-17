# frozen_string_literal: true

module Payabli
  module Session
    class Client
      # @param client [Payabli::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Initializes an embedded component session with the specified
      # configuration. Call it from your server right before you show the
      # component, then send the response's `data` object to your page
      # unchanged and pass it to the components SDK. See the
      # [Embedded components overview](/guides/embedded-components-overview)
      # for the full architecture.
      #
      # @param request_options [Hash]
      # @param params [Payabli::Session::Types::InitSessionRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :entry
      #
      # @example
      #   client.session.init_session(
      #     entry: "8cfec329267",
      #     components: [{
      #       type: "payin",
      #       config: {
      #         operation: "pay",
      #         methods: %w[card ach],
      #         payment_details: {
      #           total_amount: 25,
      #           currency: "USD"
      #         },
      #         customer_data: {
      #           first_name: "Jane",
      #           last_name: "Doe",
      #           customer_number: "C-90010"
      #         }
      #       }
      #     }],
      #     entry_point: "8cfec329267",
      #     allowed_parent_origins: ["https://checkout.example.com"]
      #   )
      #
      # @return [Payabli::Types::SessionInitResponse]
      def init_session(request_options: {}, **params)
        params = Payabli::Internal::Types::Utils.normalize_keys(params)
        request_data = Payabli::Session::Types::InitSessionRequest.new(params).to_h
        non_body_param_names = %w[entry]
        body = request_data.except(*non_body_param_names)

        headers = @client.auth_headers_for_endpoint(security: [{ "BearerAuth" => [] }])
        request = Payabli::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/#{URI.encode_uri_component(params[:entry].to_s)}/Session/init",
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
          Payabli::Types::SessionInitResponse.load(response.body)
        else
          error_class = Payabli::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code)
        end
      end
    end
  end
end
