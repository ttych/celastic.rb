# frozen_string_literal: true

require_relative 'common'

module Celastic
  class Cli
    class Dangling
      include Common

      def list(options: {})
        dangling_indices = service.dangling.get

        if dangling_indices.empty?
          logger.debug('Dangling#list no indices found !')
          return 0
        end

        puts dangling_indices
      end

      def import(index_uuids: [], options: {})
        index_uuids.each do |index_uuid|
          response = service.dangling.import(index_uuid)
          if response.acknowledged?
            logger.debug("Dangling#import #{index_uuid} succeded")
          else
            logger.error("Dangling#import #{index_uuid} failed")
          end
        end
      end

      def delete(index_uuids: [], options: {})
        index_uuids.each do |index_uuid|
          response = service.dangling.delete(index_uuid)
          if response.acknowledged?
            logger.debug("Dangling#delete #{index_uuid} succeded")
          else
            logger.error("Dangling#delete #{index_uuid} failed")
          end
        end
      end

      def delete_all(options: {})
        dangling_indices = service.dangling.get
        dangling_uuids = dangling_indices.map do |dangling_index|
          dangling_index['index_uuid']
        end
        delete(index_uuids: dangling_uuids, options: options)
      end
    end
  end
end
