# frozen_string_literal: true

require_relative 'logging'
require_relative 'client'
require_relative 'service/cat'
require_relative 'service/cluster'
require_relative 'service/indices'
require_relative 'service/dangling'

module Celastic
  class Service
    attr_reader :options

    def initialize(options: {})
      @options = options
    end

    def client
      @client ||= Celastic::Client.new(
        logger: logger,
        **options
      )
    end

    def logger
      @logger = Celastic.logger(log_level: options[:log_level])
    end

    def info
      client.info
    end

    def cat
      @cat ||= Service::Cat.new(service: self)
    end

    def cluster
      @cluster ||= Service::Cluster.new(service: self)
    end

    def indices
      @indices ||= Service::Indices.new(service: self)
    end
    alias index indices

    def dangling
      @dangling ||= Service::Dangling.new(service: self)
    end
  end
end
