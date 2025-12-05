# frozen_string_literal: true

require_relative 'common'

module Celastic
  class Cli
    class Indices
      include Common

      def get(index_patterns, options: {})
        logger.debug("Index#get index_patterns:#{index_patterns}")

        indices = service.indices.get(index_pattern: index_patterns.first, options: options)

        if indices.empty?
          logger.debug('Index#get no indices found !')
          return 0
        end

        headings = ['Health', 'Status', 'Index Name', 'UUID', 'Pri', 'Rep', 'Docs', 'Size (MB)']
        rows = indices.map do |idx|
          [
            idx['health'],
            idx['status'],
            idx['index'],
            idx['uuid'],
            idx['pri'],
            idx['rep'],
            idx['docs.count'],
            idx['store.size']
          ]
        end
        table = Terminal::Table.new(headings: headings, rows: rows)
        puts table
      end
    end
  end
end
