# frozen_string_literal: true

require_relative "wiremock_test_case"

class SessionWireTest < WireMockTestCase
  def setup
    super

    @client = Payabli::Client.new(
      client_id: "test-client-id",
      client_secret: "test-client-secret",
      api_key: "test-api-key",
      base_url: WIREMOCK_BASE_URL
    )
  end

  def test_session_init_session_with_wiremock
    test_id = "session.init_session.0"

    @client.session.init_session(
      entry: "8cfec329267",
      components: [{
        type: "payin",
        config: {
          operation: "pay",
          methods: %w[card ach],
          payment_details: {
            total_amount: 25,
            currency: "USD"
          },
          customer_data: {
            first_name: "Jane",
            last_name: "Doe",
            customer_number: "C-90010"
          }
        }
      }],
      entry_point: "8cfec329267",
      allowed_parent_origins: ["https://checkout.example.com"],
      request_options: {
        additional_headers: {
          "X-Test-Id" => "session.init_session.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v2/8cfec329267/Session/init",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "POST",
      url_path: "/v2/8cfec329267/Session/init",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end
end
