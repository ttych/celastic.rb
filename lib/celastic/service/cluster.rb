# frozen_string_literal: true

require_relative 'common'

module Celastic
  class Service
    class Cluster
      include Common

      # # INDICES_HEADERS = ['*']
      # INDICES_HEADERS = ['health', 'status', 'index', 'uuid', 'pri', 'rep', 'docs.count', 'docs.deleted',
      #                    'store.size', 'pri.store.size'].freeze

      def health(options: {})
        service.client.cluster.health
        # service.client.cat.indices(
        #   h: options.fetch(:headers, INDICES_HEADERS),
        #   format: options.fetch(:format, CAT_FORMAT)
        # )
      end

      # # NODES_HEADERS = ['*']
      # NODES_HEADERS = ['ip', 'heap.percent', 'ram.percent', 'cpu', 'load_1m', 'load_5m', 'load_15m',
      #                  'node.role', 'master', 'name'].freeze

      # def nodes(options: {})
      #   service.client.cat.nodes(
      #     v: options.fetch(:verbose, CAT_VERBOSE).to_s,
      #     h: options.fetch(:headers, INDICES_HEADERS),
      #     format: options.fetch(:format, CAT_FORMAT)
      #   )
      # end
    end
  end
end
