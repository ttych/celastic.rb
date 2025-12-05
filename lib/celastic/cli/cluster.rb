# frozen_string_literal: true

require_relative 'common'

module Celastic
  class Cli
    class Cluster
      include Common

      VERSION_KEYS = %w[number lucene_version build_date].freeze

      def version(options: {})
        version_raw_data = service.info['version']

        return {} unless version_raw_data&.any?

        version_keys = options.fetch(:keys, VERSION_KEYS)
        version_data = version_raw_data.slice(*version_keys)
        display(version_data, title: 'version')
      end

      def health(options: {})
        health_data = service.cluster.health
        display(health_data, title: 'health')
      end
    end
  end
end
