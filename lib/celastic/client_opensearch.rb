# frozen_string_literal: true

module Celastic
  class ClientOpensearch
    include ClientCommon

    def initialize_local
      require 'opensearch'
    end

    def client
      @client ||= OpenSearch::Client.new(
        **_client_options
      )
    end
  end
end
