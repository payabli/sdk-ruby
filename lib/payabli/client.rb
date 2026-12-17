# frozen_string_literal: true

module Payabli
  class Client
    # @param base_url [String, nil]
    # @param client_id [String, nil]
    # @param client_secret [String, nil]
    # @param api_key [String]
    # @param max_retries [Integer]
    #
    # @return [void]
    def initialize(base_url: nil, client_id: ENV.fetch("OAUTH_CLIENT_ID", nil), client_secret: ENV.fetch("OAUTH_CLIENT_SECRET", nil), api_key: nil, max_retries: 2)
      if !client_id.to_s.empty? && !client_secret.to_s.empty?
        # Create an unauthenticated client for the auth endpoint
        auth_raw_client = Payabli::Internal::Http::RawClient.new(
          base_url: base_url || Payabli::Environment::SANDBOX,
          headers: {
            "X-Fern-Language" => "Ruby"
          }
        )

        # Create the auth client for token retrieval
        auth_client = Payabli::Token::Client.new(client: auth_raw_client)

        # Create the OAuth provider with the auth client and credentials
        @oauth_provider = Payabli::Internal::OAuthProvider.new(
          auth_client: auth_client,
          options: { base_url: base_url, client_id: client_id, client_secret: client_secret }
        )
      end

      @raw_client = Payabli::Internal::Http::RawClient.new(
        base_url: base_url || Payabli::Environment::SANDBOX,
        headers: {
          "User-Agent" => "payabli/3.0.25",
          "X-Fern-Language" => "Ruby"
        },
        auth_provider: Payabli::Internal::RoutingAuthProvider.new(
          api_key: api_key,
          oauth_provider: @oauth_provider
        ),
        max_retries: max_retries
      )
    end

    # @return [Payabli::Bill::Client]
    def bill
      @bill ||= Payabli::Bill::Client.new(client: @raw_client)
    end

    # @return [Payabli::Customer::Client]
    def customer
      @customer ||= Payabli::Customer::Client.new(client: @raw_client)
    end

    # @return [Payabli::CheckCapture::Client]
    def check_capture
      @check_capture ||= Payabli::CheckCapture::Client.new(client: @raw_client)
    end

    # @return [Payabli::MoneyIn::Client]
    def money_in
      @money_in ||= Payabli::MoneyIn::Client.new(client: @raw_client)
    end

    # @return [Payabli::Token::Client]
    def token
      @token ||= Payabli::Token::Client.new(client: @raw_client)
    end

    # @return [Payabli::Session::Client]
    def session
      @session ||= Payabli::Session::Client.new(client: @raw_client)
    end

    # @return [Payabli::Subscription::Client]
    def subscription
      @subscription ||= Payabli::Subscription::Client.new(client: @raw_client)
    end

    # @return [Payabli::Invoice::Client]
    def invoice
      @invoice ||= Payabli::Invoice::Client.new(client: @raw_client)
    end

    # @return [Payabli::PaymentLink::Client]
    def payment_link
      @payment_link ||= Payabli::PaymentLink::Client.new(client: @raw_client)
    end

    # @return [Payabli::TokenStorage::Client]
    def token_storage
      @token_storage ||= Payabli::TokenStorage::Client.new(client: @raw_client)
    end

    # @return [Payabli::Paypoint::Client]
    def paypoint
      @paypoint ||= Payabli::Paypoint::Client.new(client: @raw_client)
    end

    # @return [Payabli::HostedPaymentPages::Client]
    def hosted_payment_pages
      @hosted_payment_pages ||= Payabli::HostedPaymentPages::Client.new(client: @raw_client)
    end

    # @return [Payabli::PaymentMethodDomain::Client]
    def payment_method_domain
      @payment_method_domain ||= Payabli::PaymentMethodDomain::Client.new(client: @raw_client)
    end

    # @return [Payabli::Import::Client]
    def import
      @import ||= Payabli::Import::Client.new(client: @raw_client)
    end

    # @return [Payabli::Query::Client]
    def query
      @query ||= Payabli::Query::Client.new(client: @raw_client)
    end

    # @return [Payabli::Ocr::Client]
    def ocr
      @ocr ||= Payabli::Ocr::Client.new(client: @raw_client)
    end

    # @return [Payabli::Notificationlogs::Client]
    def notificationlogs
      @notificationlogs ||= Payabli::Notificationlogs::Client.new(client: @raw_client)
    end

    # @return [Payabli::Device::Client]
    def device
      @device ||= Payabli::Device::Client.new(client: @raw_client)
    end

    # @return [Payabli::Taptopay::Client]
    def taptopay
      @taptopay ||= Payabli::Taptopay::Client.new(client: @raw_client)
    end

    # @return [Payabli::DeviceOrder::Client]
    def device_order
      @device_order ||= Payabli::DeviceOrder::Client.new(client: @raw_client)
    end

    # @return [Payabli::Cloud::Client]
    def cloud
      @cloud ||= Payabli::Cloud::Client.new(client: @raw_client)
    end

    # @return [Payabli::LineItem::Client]
    def line_item
      @line_item ||= Payabli::LineItem::Client.new(client: @raw_client)
    end

    # @return [Payabli::Businesses::Client]
    def businesses
      @businesses ||= Payabli::Businesses::Client.new(client: @raw_client)
    end

    # @return [Payabli::People::Client]
    def people
      @people ||= Payabli::People::Client.new(client: @raw_client)
    end

    # @return [Payabli::Paypoints::Client]
    def paypoints
      @paypoints ||= Payabli::Paypoints::Client.new(client: @raw_client)
    end

    # @return [Payabli::Organizations::Client]
    def organizations
      @organizations ||= Payabli::Organizations::Client.new(client: @raw_client)
    end

    # @return [Payabli::PaymentMethods::Client]
    def payment_methods
      @payment_methods ||= Payabli::PaymentMethods::Client.new(client: @raw_client)
    end

    # @return [Payabli::BoardingTemplates::Client]
    def boarding_templates
      @boarding_templates ||= Payabli::BoardingTemplates::Client.new(client: @raw_client)
    end

    # @return [Payabli::Applications::Client]
    def applications
      @applications ||= Payabli::Applications::Client.new(client: @raw_client)
    end

    # @return [Payabli::Boarding::Client]
    def boarding
      @boarding ||= Payabli::Boarding::Client.new(client: @raw_client)
    end

    # @return [Payabli::Templates::Client]
    def templates
      @templates ||= Payabli::Templates::Client.new(client: @raw_client)
    end

    # @return [Payabli::Export::Client]
    def export
      @export ||= Payabli::Export::Client.new(client: @raw_client)
    end

    # @return [Payabli::Organization::Client]
    def organization
      @organization ||= Payabli::Organization::Client.new(client: @raw_client)
    end

    # @return [Payabli::Management::Client]
    def management
      @management ||= Payabli::Management::Client.new(client: @raw_client)
    end

    # @return [Payabli::Statistic::Client]
    def statistic
      @statistic ||= Payabli::Statistic::Client.new(client: @raw_client)
    end

    # @return [Payabli::Notification::Client]
    def notification
      @notification ||= Payabli::Notification::Client.new(client: @raw_client)
    end

    # @return [Payabli::User::Client]
    def user
      @user ||= Payabli::User::Client.new(client: @raw_client)
    end

    # @return [Payabli::Vendor::Client]
    def vendor
      @vendor ||= Payabli::Vendor::Client.new(client: @raw_client)
    end

    # @return [Payabli::GhostCard::Client]
    def ghost_card
      @ghost_card ||= Payabli::GhostCard::Client.new(client: @raw_client)
    end

    # @return [Payabli::MoneyOut::Client]
    def money_out
      @money_out ||= Payabli::MoneyOut::Client.new(client: @raw_client)
    end

    # @return [Payabli::Funding::Client]
    def funding
      @funding ||= Payabli::Funding::Client.new(client: @raw_client)
    end

    # @return [Payabli::Wallet::Client]
    def wallet
      @wallet ||= Payabli::Wallet::Client.new(client: @raw_client)
    end

    # @return [Payabli::PayoutSubscription::Client]
    def payout_subscription
      @payout_subscription ||= Payabli::PayoutSubscription::Client.new(client: @raw_client)
    end

    # @return [Payabli::ChargeBacks::Client]
    def charge_backs
      @charge_backs ||= Payabli::ChargeBacks::Client.new(client: @raw_client)
    end

    # @return [Payabli::CaseManagement::Client]
    def case_management
      @case_management ||= Payabli::CaseManagement::Client.new(client: @raw_client)
    end

    # @return [Payabli::Billing::Client]
    def billing
      @billing ||= Payabli::Billing::Client.new(client: @raw_client)
    end
  end
end
