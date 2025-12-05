# frozen_string_literal: true

module Celastic
  class Service
    class Response
      attr_reader :response

      def initialize(response)
        @response = response
      end

      def acknowledged?
        return true if response['acknowledged']

        false
      end

      def failed?
        !acknowledged?
      end
    end
  end
end
