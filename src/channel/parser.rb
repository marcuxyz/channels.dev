module Channel
  class Parser

    def self.parse(item)
      new(item).to_dict
    end

    def to_dict
      {
        title: title,
        description: description,
        thumbnail_url: thumbnail_url,
        subscriber_count: subscriber_count,
        video_count: video_count,
        custom_url: custom_url,
        country: country,
        channel_id:  channel_id
      }
    end

    private

    attr_reader :item

    def initialize(item)
      if item.key?('items') && item['items'].is_a?(Array)
        @item = item['items'][0]
      end

      required_keys.each do |key|
        raise ArgumentError.new("Data doesn't contain required key: #{key}") unless @item.key?(key)
      end
    end

    # Returns the title of the item from the snippet hash.
    #
    # @return the title of the item
    def title
      item['snippet']['title']
    end

    # Returns the description of the item from the snippet hash.
    #
    # @return the description of the item
    def description
      item['snippet']['description']
    end

    # Returns the thumbnail_url of the item from the snippet hash.
    #
    # @return the thumbnail_url of the item
    def thumbnail_url
      item['snippet']['thumbnails']['default']['url']
    end

    # Returns the number of channel subscribers.
    #
    # @return number of subscribers as integer
    def subscriber_count
      count = item['statistics']['subscriberCount'].to_i

      return "#{(count / 1_000_000.0).round(1)}M subscribers" if count >= 1_000_000
      return "#{(count / 1_000.0).round(1)}K subscribers" if count >= 1_000

      '0 subscribers'
    end

    def video_count
      return item['statistics']['videoCount'].to_i
    end

    def custom_url
      return item['snippet']['customUrl']
    end

    def country
      return item['snippet']['country']
    end

    def channel_id
      return item['id']
    end

    # Returns the list of required keys for the item.
    #
    # @return ["snippet", "statistics"] an array containing the required keys
    def required_keys
      ["snippet", "statistics"]
    end
  end
end
