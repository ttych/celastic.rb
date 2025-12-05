# frozen_string_literal: true

require_relative 'common'

module Celastic
  class Cli
    class Cat
      include Common

      def indices(index_pattern = '*', options: {})
        puts options
        logger.debug('cat#indices')

        indices = service.cat.indices(index_pattern, options: options)
        display(indices, title: '_cat/indices')
      end

      def nodes(options: {})
        logger.debug('cat#nodes')

        nodes = service.cat.nodes(options: options)
        display(nodes, title: '_cat/nodes')
      end
    end
  end
end
