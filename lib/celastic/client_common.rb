# frozen_string_literal: true

module Celastic
  module ClientCommon
    RETRY_ON_FAILURE = 3
    REQUEST_TIMEOUT = 60
    SSL_VERIFY = true
    SSL_CA = nil

    attr_reader :url, :username, :password, :logger, :options

    def initialize(url:, username: nil, password: nil, logger: nil, **options)
      @url = url
      @username = username
      @password = password
      @logger = logger

      @options = options

      initialize_local
    end

    def initialize_local
    end

    def load_gem_with_version(gem_name, gem_version, require_name)
      logger.debug("# Loading #{gem_name}:#{gem_version}")

      begin
        gem(gem_name, gem_version)
        require require_name
      rescue StandardError => e
        logger.error("# Loading ERROR #{gem_name}:#{gem_version} : #{e.message}")
        raise e
      end
    end

    def client
      raise 'Not Implemented'
    end

    def _client_options
      {
        host: url,
        user: username,
        password: password,
        transport_options: {
          ssl: {
            verify: options.fetch(:ssl_verify, SSL_VERIFY),
            ca_file: options.fetch(:ca, SSL_CA)
          }.compact
        },
        retry_on_failure: options.fetch(:retry_on_failure, RETRY_ON_FAILURE),
        request_timeout: options.fetch(:request_timeout, REQUEST_TIMEOUT),
        logger: logger,
        tracer: logger
      }.compact
    end

    def method_missing(method_name, *, &)
      if client.respond_to?(method_name)
        client.public_send(method_name, *, &)
      else
        super
      end
    end

    def respond_to_missing?(method_name, include_private = false)
      client.respond_to?(method_name, include_private) || super
    end
  end
end
