# frozen_string_literal: true

module Celastic
  class Cli
    module Common
      attr_reader :cli

      def initialize(cli:)
        @cli = cli
      end

      def service
        cli.service
      end

      def logger
        cli.logger
      end

      def options
        cli.options
      end

      def display(...)
        cli.display(...)
      end
    end
  end
end
