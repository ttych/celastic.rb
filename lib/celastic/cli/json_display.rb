# frozen_string_literal: true

require 'json'

module Celastic
  class Cli
    class JsonDisplay
      def display(data, **_options)
        puts JSON.pretty_generate(data)
      end
    end
  end
end
