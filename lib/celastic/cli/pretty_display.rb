# frozen_string_literal: true

require 'terminal-table'

module Celastic
  class Cli
    class PrettyDisplay
      def display(data, **)
        if data.is_a?(Hash)
          display_hash(data, **)
          return
        end
        if data.is_a?(Array)
          display_table(data, **)
          return
        end
        display_as_string(data, **)
      end

      def display_hash(data, **options)
        table = Terminal::Table.new do |t|
          t.title = options[:title] if options[:title]
          t.headings = options.fetch(:headings, [])
          data.each do |key, value|
            t.add_row [key, value]
          end
        end

        puts table
      end

      def display_table(data, **options)
        columns = data.flat_map(&:keys).uniq
        table = Terminal::Table.new do |t|
          t.title = options[:title] if options[:title]
          t.headings = columns.map(&:to_s)
          data.each do |entry|
            t.add_row(columns.map { |column| entry[column] })
          end
        end

        puts table
      end

      def display_as_string(data, **_options)
        puts data
      end
    end
  end
end
