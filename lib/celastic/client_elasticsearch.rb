# frozen_string_literal: true

require_relative 'client_common'

module Celastic
  class ClientElasticsearch
    include ClientCommon

    def initialize_local
      require 'elasticsearch'
    end

    def client
      @client ||= Elasticsearch::Client.new(
        **_client_options
      )
    end
  end
end
