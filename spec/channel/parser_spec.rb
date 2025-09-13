# frozen_string_literal: true
require 'json'

require_relative "../../src/channel/parser"

describe Channel::Parser do
  context "#parse" do
    it "its valid channel" do
      response = channel_response

      result = described_class.parse(response)

      expect(result[:title]).to eq "Google for Developers"
      expect(result[:description]).to eq "Subscribe to join a community of creative developers and learn the latest in Google technology — from AI and cloud, to mobile and web.\n\nExplore more at developers.google.com\n\n"
      expect(result[:thumbnail_url]).to eq "https://yt3.ggpht.com/2eI1TjX447QZFDe6R32K0V2mjbVMKT5mIfQR-wK5bAsxttS_7qzUDS1ojoSKeSP0NuWd6sl7qQ=s88-c-k-c0x00ffffff-no-rj"
      expect(result[:subscriber_count]).to eq "2.5M subscribers"
    end
  end

  private

  def channel_response
    response = File.read("spec/fixtures/response.json")
    JSON.parse(response)
  end
end
