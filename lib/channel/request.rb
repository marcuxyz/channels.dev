module Channel
  class Request
    attr_reader :handle, :api_key

    def initialize(handle)
      @api_key = ENV.fetch('YOUTUBE_API_KEY', 'default_api_key')

      raise ArgumentError, 'API key is missing' if @api_key.nil? || @api_key.strip.empty?

      @handle = format_handle(handle)
    end

    def perform
    end

    private

    def format_handle(handle)
      return "@#{handle}" unless handle.start_with?('@')

      handle
    end
  end
end
