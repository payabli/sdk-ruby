# frozen_string_literal: true

require_relative "wiremock_test_case"

class DeviceWireTest < WireMockTestCase
  def setup
    super

    @client = Payabli::Client.new(
      client_id: "test-client-id",
      client_secret: "test-client-secret",
      api_key: "test-api-key",
      base_url: WIREMOCK_BASE_URL
    )
  end

  def test_device_challenge_with_wiremock
    test_id = "device.challenge.0"

    @client.device.challenge(
      entry: "8cfec329267",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "device.challenge.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/Device/challenge/8cfec329267",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "POST",
      url_path: "/Device/challenge/8cfec329267",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end

  def test_device_update_status_with_wiremock
    test_id = "device.update_status.0"

    @client.device.update_status(
      entry: "8cfec329267",
      device_id: "499585-389fj484-3jcj8hj3",
      device_status: 0,
      request_options: {
        additional_headers: {
          "X-Test-Id" => "device.update_status.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/Device/status/8cfec329267/499585-389fj484-3jcj8hj3",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "PATCH",
      url_path: "/Device/status/8cfec329267/499585-389fj484-3jcj8hj3",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end

  def test_device_unregister_with_wiremock
    test_id = "device.unregister.0"

    @client.device.unregister(
      entry: "8cfec329267",
      device_id: "499585-389fj484-3jcj8hj3",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "device.unregister.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/Device/unregister/8cfec329267/499585-389fj484-3jcj8hj3",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "POST",
      url_path: "/Device/unregister/8cfec329267/499585-389fj484-3jcj8hj3",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end

  def test_device_force_unregister_with_wiremock
    test_id = "device.force_unregister.0"

    @client.device.force_unregister(
      entry: "8cfec329267",
      device_id: "499585-389fj484-3jcj8hj3",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "device.force_unregister.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/Device/unregister/force/8cfec329267/499585-389fj484-3jcj8hj3",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "POST",
      url_path: "/Device/unregister/force/8cfec329267/499585-389fj484-3jcj8hj3",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end
end
