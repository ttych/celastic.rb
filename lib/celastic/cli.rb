# frozen_string_literal: true

require_relative '../celastic'

require_relative 'cli/cluster'
require_relative 'cli/cat'
require_relative 'cli/indices'
require_relative 'cli/shard'
require_relative 'cli/dangling'
require_relative 'cli/pretty_display'
require_relative 'cli/json_display'

module Celastic
  class Cli
    attr_reader :options

    def initialize(options: {})
      @options = options
    end

    def cluster
      @cluster ||= Celastic::Cli::Cluster.new(cli: self)
    end

    def cat
      @cat ||= Celastic::Cli::Cat.new(cli: self)
    end

    def indices
      @indices ||= Celastic::Cli::Indices.new(cli: self)
    end

    def shard
      @shard ||= Celastic::Cli::Shard.new(cli: self)
    end

    def dangling
      @dangling ||= Celastic::Cli::Dangling.new(cli: self)
    end

    def service
      @service ||= Celastic::Service.new(options: options)
    end

    def logger
      service.logger
    end

    def display(data, **)
      display_strategy.display(data, **)
    end

    def display_strategy
      case options[:format].to_sym
      when :json
        JsonDisplay.new
      else
        PrettyDisplay.new
      end
    end
  end
end
