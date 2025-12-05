# frozen_string_literal: true

require_relative 'common'

module Celastic
  class Service
    class Indices
      include Common

      LIST_FEATURES = %w[aliases mappings settings].freeze
      LIST_ALLOW_NO_INDICES = true

      def get(index: '*', options: {})
        service.client.indices.get(
          index: index,
          allow_no_indices: options.fetch(:allow_no_indices, LIST_ALLOW_NO_INDICES)
        )
      end
    end
  end
end
