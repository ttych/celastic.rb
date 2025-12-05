# frozen_string_literal: true

require_relative 'common'

module Celastic
  class Service
    class Cat
      include Common

      CAT_FORMAT = 'json'
      CAT_VERBOSE = true

      # INDICES_HEADERS = ['*']
      INDICES_HEADERS = ['health', 'status', 'index', 'uuid', 'pri', 'rep', 'docs.count',
                         'docs.deleted', 'store.size', 'pri.store.size'].freeze
      INDICES_SORT_KEY = 'index'

      def indices(index_pattern = '*', options: {})
        client.cat.indices(
          index: index_pattern,
          h: options[:headers] || INDICES_HEADERS,
          s: options[:sort] || INDICES_SORT_KEY,
          v: options[:verbose] || CAT_VERBOSE,
          format: options[:format] || CAT_FORMAT
        )
      end

      # NODES_HEADERS = ['id', 'ip', 'port', 'v', 'm']
      NODES_HEADERS = ['ip', 'heap.percent', 'ram.percent', 'cpu',
                       'load_1m', 'load_5m', 'load_15m',
                       'node.role', 'master', 'name'].freeze

      def nodes(options: {})
        client.cat.nodes(
          h: options[:headers] || NODES_HEADERS,
          v: options[:verbose] || CAT_VERBOSE,
          format: options[:format] || CAT_FORMAT
        )
      end
    end
  end
end
