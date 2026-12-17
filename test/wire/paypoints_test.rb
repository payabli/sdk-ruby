# frozen_string_literal: true

require_relative "wiremock_test_case"

class PaypointsWireTest < WireMockTestCase
  def setup
    super

    @client = Payabli::Client.new(
      client_id: "test-client-id",
      client_secret: "test-client-secret",
      api_key: "test-api-key",
      base_url: WIREMOCK_BASE_URL
    )
  end

  def test_paypoints_list_paypoints_with_wiremock
    test_id = "paypoints.list_paypoints.0"

    @client.paypoints.list_paypoints(
      limit: 1,
      page: 1,
      request_options: {
        additional_headers: {
          "X-Test-Id" => "paypoints.list_paypoints.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v2/paypoints",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "GET",
      url_path: "/v2/paypoints",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end

  def test_paypoints_create_paypoint_with_wiremock
    test_id = "paypoints.create_paypoint.0"

    @client.paypoints.create_paypoint(
      paypoint_type: "merchant",
      doing_business_as: "Rose Gardens",
      description: "Boutique flower shop",
      website: "https://example.com",
      customer_service_phone: "3055551212",
      customer_service_email: "support@example.com",
      timezone: "America/New_York",
      business_reference: "019fed1a-3d6e-75d3-a81e-cba3874b0a55",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "paypoints.create_paypoint.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v2/paypoints",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "POST",
      url_path: "/v2/paypoints",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end

  def test_paypoints_get_paypoint_with_wiremock
    test_id = "paypoints.get_paypoint.0"

    @client.paypoints.get_paypoint(
      paypoint_reference: "019ff064-c690-7679-a73e-688418aadc7c",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "paypoints.get_paypoint.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v2/paypoints/019ff064-c690-7679-a73e-688418aadc7c",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "GET",
      url_path: "/v2/paypoints/019ff064-c690-7679-a73e-688418aadc7c",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end

  def test_paypoints_update_paypoint_with_wiremock
    test_id = "paypoints.update_paypoint.0"

    @client.paypoints.update_paypoint(
      paypoint_reference: "019ff064-c690-7679-a73e-688418aadc7c",
      description: "Updated description",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "paypoints.update_paypoint.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v2/paypoints/019ff064-c690-7679-a73e-688418aadc7c",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v2/paypoints/019ff064-c690-7679-a73e-688418aadc7c",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end

  def test_paypoints_get_paypoint_addresses_with_wiremock
    test_id = "paypoints.get_paypoint_addresses.0"

    @client.paypoints.get_paypoint_addresses(
      paypoint_reference: "019ff3a8-2c41-7b0e-9d52-6e1f0c84a7b3",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "paypoints.get_paypoint_addresses.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v2/paypoints/019ff3a8-2c41-7b0e-9d52-6e1f0c84a7b3/addresses",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "GET",
      url_path: "/v2/paypoints/019ff3a8-2c41-7b0e-9d52-6e1f0c84a7b3/addresses",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end

  def test_paypoints_replace_paypoint_addresses_with_wiremock
    test_id = "paypoints.replace_paypoint_addresses.0"

    @client.paypoints.replace_paypoint_addresses(
      paypoint_reference: "019ff3a8-2c41-7b0e-9d52-6e1f0c84a7b3",
      addresses: [{
        type: "physical",
        location: "retail",
        address_line_1: "88 Greenwich St",
        city_locality: "New York",
        state_province: "NY",
        postal_code: "10006",
        country: "US"
      }, {
        type: "mailing",
        address_line_1: "PO Box 1234",
        city_locality: "New York",
        state_province: "NY",
        postal_code: "10008",
        country: "US"
      }],
      request_options: {
        additional_headers: {
          "X-Test-Id" => "paypoints.replace_paypoint_addresses.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "PUT",
      url_path: "/v2/paypoints/019ff3a8-2c41-7b0e-9d52-6e1f0c84a7b3/addresses",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "PUT",
      url_path: "/v2/paypoints/019ff3a8-2c41-7b0e-9d52-6e1f0c84a7b3/addresses",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end

  def test_paypoints_delete_paypoint_addresses_with_wiremock
    test_id = "paypoints.delete_paypoint_addresses.0"

    @client.paypoints.delete_paypoint_addresses(
      paypoint_reference: "019ff3a8-2c41-7b0e-9d52-6e1f0c84a7b3",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "paypoints.delete_paypoint_addresses.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v2/paypoints/019ff3a8-2c41-7b0e-9d52-6e1f0c84a7b3/addresses",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v2/paypoints/019ff3a8-2c41-7b0e-9d52-6e1f0c84a7b3/addresses",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end
end
