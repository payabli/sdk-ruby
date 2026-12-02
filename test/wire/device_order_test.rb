# frozen_string_literal: true

require_relative "wiremock_test_case"

class DeviceOrderWireTest < WireMockTestCase
  def setup
    super

    @client = Payabli::Client.new(
      client_id: "test-client-id",
      client_secret: "test-client-secret",
      api_key: "test-api-key",
      base_url: WIREMOCK_BASE_URL
    )
  end

  def test_device_order_get_device_ordering_enabled_with_wiremock
    test_id = "device_order.get_device_ordering_enabled.0"

    @client.device_order.get_device_ordering_enabled(
      entry: "8cfec329267",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "device_order.get_device_ordering_enabled.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/DeviceOrder/enabled/8cfec329267",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "GET",
      url_path: "/DeviceOrder/enabled/8cfec329267",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end

  def test_device_order_get_device_order_catalog_with_wiremock
    test_id = "device_order.get_device_order_catalog.0"

    @client.device_order.get_device_order_catalog(request_options: {
      additional_headers: {
        "X-Test-Id" => "device_order.get_device_order_catalog.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/DeviceOrder/catalog",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "GET",
      url_path: "/DeviceOrder/catalog",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end

  def test_device_order_get_device_order_recipients_with_wiremock
    test_id = "device_order.get_device_order_recipients.0"

    @client.device_order.get_device_order_recipients(request_options: {
      additional_headers: {
        "X-Test-Id" => "device_order.get_device_order_recipients.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/DeviceOrder/recipients",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "GET",
      url_path: "/DeviceOrder/recipients",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end

  def test_device_order_submit_device_order_with_wiremock
    test_id = "device_order.submit_device_order.0"

    @client.device_order.submit_device_order(
      idempotency_key: "a3f1c9e2-order-2026-10-16",
      entry_name: "8cfec329267",
      lines: [{
        device_profile_id: 67,
        quantity: 1
      }],
      bill_to: {
        line_1: "123 Main St",
        city: "Austin",
        state: "TX",
        zip: "78701",
        country: "US"
      },
      ship_to: {
        line_1: "123 Main St",
        city: "Austin",
        state: "TX",
        zip: "78701",
        country: "US"
      },
      contact_name: "Jordan Smith",
      contact_email: "jordan.smith@example.com",
      contact_phone: "5555550100",
      payment_option: "PayNow",
      terms_accepted: true,
      pay_inline: true,
      request_options: {
        additional_headers: {
          "X-Test-Id" => "device_order.submit_device_order.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/DeviceOrder",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "POST",
      url_path: "/DeviceOrder",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end

  def test_device_order_get_device_order_with_wiremock
    test_id = "device_order.get_device_order.0"

    @client.device_order.get_device_order(
      order_number: "DO-000035",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "device_order.get_device_order.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/DeviceOrder/DO-000035",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "GET",
      url_path: "/DeviceOrder/DO-000035",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end

  def test_device_order_pay_device_order_with_wiremock
    test_id = "device_order.pay_device_order.0"

    @client.device_order.pay_device_order(
      order_number: "DO-000035",
      stored_method_id: "5084e643-a817-438c-adce-aed156326aae-854468",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "device_order.pay_device_order.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/DeviceOrder/DO-000035/pay",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "POST",
      url_path: "/DeviceOrder/DO-000035/pay",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end

  def test_device_order_cancel_device_order_with_wiremock
    test_id = "device_order.cancel_device_order.0"

    @client.device_order.cancel_device_order(
      order_number: "DO-000036",
      reason: "Ordered the wrong device",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "device_order.cancel_device_order.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/DeviceOrder/DO-000036/cancel",
      query_params: nil,
      expected: 1
    )

    verify_auth_headers(
      test_id: test_id,
      method: "POST",
      url_path: "/DeviceOrder/DO-000036/cancel",
      matchers: [
        { name: "Authorization", kind: "present" },
        { name: "requestToken", kind: "absent" }
      ]
    )
  end
end
