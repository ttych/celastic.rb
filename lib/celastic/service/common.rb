# frozen_string_literal: true

module Celastic
  class Service
    module Common
      attr_reader :service

      def initialize(service:)
        @service = service
      end

      def client
        service.client
      end

      def logger
        service.logger
      end

      def service_options
        service.options
      end
    end
  end
end
