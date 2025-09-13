module Channel
  class Parser
    # Parses the channel data and returns a new Parser instance.
    #
    # @param item [Hash] The raw channel data from the API response
    # @return [Channel::Parser] A new Parser instance initialized with the item
    def self.parse(item)
      new(item).to_dict
    end

    # Converts the parsed channel data into a dictionary/hash.
    #
    # @return [Hash] A hash containing all the parsed channel attributes
    def to_dict
      {
        title: title,
        description: description,
        thumbnail_url: thumbnail_url,
        subscriber_count: subscriber_count,
        video_count: video_count,
        custom_url: custom_url,
        country: country,
        channel_id: channel_id
      }
    end

    private

    attr_reader :item

    # Initializes a new Parser instance with the given item.
    #
    # @param item [Hash] The channel data item from the API response
    # @raise [ArgumentError] If the item is missing required keys
    def initialize(item)
      @item = item['items'][0] if item.key?('items') && item['items'].is_a?(Array)

      required_keys.each do |key|
        raise ArgumentError.new("Data doesn't contain required key: #{key}") unless @item.key?(key)
      end
    end

    # Returns the title of the channel.
    #
    # @return [String] The channel title
    def title
      item['snippet']['title']
    end

    # Returns the description of the channel.
    #
    # @return [String] The channel description
    def description
      item['snippet']['description']
    end

    # Returns the thumbnail URL of the channel.
    #
    # @return [String] The URL of the channel's thumbnail image
    def thumbnail_url
      item['snippet']['thumbnails']['default']['url']
    end

    # Returns the formatted subscriber count of the channel.
    #
    # @return [String] The subscriber count formatted as "X.XM subscribers", "X.XK subscribers", or "0 subscribers"
    def subscriber_count
      count = item['statistics']['subscriberCount'].to_i

      return "#{(count / 1_000_000.0).round(1)}M subscribers" if count >= 1_000_000
      return "#{(count / 1_000.0).round(1)}K subscribers" if count >= 1_000

      '0 subscribers'
    end

    # Returns the video count of the channel.
    #
    # @return [Integer] The number of videos in the channel
    def video_count
      item['statistics']['videoCount'].to_i
    end

    # Returns the custom URL of the channel.
    #
    # @return [String] The custom URL (e.g., "@username")
    def custom_url
      item['snippet']['customUrl']
    end

    # Returns the country code of the channel.
    #
    # @return [String] The two-letter country code (e.g., "US")
    def country
      item['snippet']['country']
    end

    # Returns the channel ID.
    #
    # @return [String] The unique channel ID
    def channel_id
      item['id']
    end

    # Returns the list of required keys that must be present in the item.
    #
    # @return [Array<String>] An array containing the required keys: ["snippet", "statistics"]
    def required_keys
      %w[snippet statistics]
    end
  end
end
