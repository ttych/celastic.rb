# frozen_string_literal: true

require_relative 'client_elasticsearch'
require_relative 'client_opensearch'

module Celastic
  class Client
    CLIENT_CLASSES = {
      elasticsearch: ClientElasticsearch,
      elastic: ClientElasticsearch,
      es: ClientElasticsearch,
      opensearch: ClientOpensearch,
      'opensearch-ruby': ClientOpensearch,
      os: ClientOpensearch
    }.freeze

    DEFAULT_CLIENT = 'elasticsearch'
    DEFAULT_VERSION = nil

    def self.new(**options)
      client_type = options[:client] || DEFAULT_CLIENT
      options[:client_version] || DEFAULT_VERSION
      client_class = CLIENT_CLASSES[client_type.downcase.to_sym]

      unless client_class
        raise "Unsupported client type: #{client_type}. Use: elasticsearch or opensearch"
      end

      client_class.new(**options)
    end
  end
end
