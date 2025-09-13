# frozen_string_literal: true
require 'json'

require_relative "../../src/channel/parser"

describe Channel::Parser do
  context "#parse" do
    let(:channel_mock) { channel_response }
    let(:response) { described_class.parse(channel_mock) }

    it 'has a valid title' do
      expect(response[:title]).to eq "Google for Developers"
    end

    it 'has a valid description' do
      expect(response[:description]).to eq "Subscribe to join a community of creative developers and learn the latest in Google technology — from AI and cloud, to mobile and web.\n\nExplore more at developers.google.com\n\n"
    end

    it 'has a valid thumbnail url' do
      expect(response[:thumbnail_url]).to eq "https://yt3.ggpht.com/2eI1TjX447QZFDe6R32K0V2mjbVMKT5mIfQR-wK5bAsxttS_7qzUDS1ojoSKeSP0NuWd6sl7qQ=s88-c-k-c0x00ffffff-no-rj"
    end

    it 'has a valid subscriber count' do
      expect(response[:subscriber_count]).to eq "2.5M subscribers"
    end

    it 'has a valid video count' do
      expect(response[:video_count]).to eq 6741
    end

    it 'has a valid custom url' do
      expect(response[:custom_url]).to eq "@googledevelopers"
    end

    it 'has a valid country url' do
      expect(response[:country]).to eq "US"
    end

    it 'has a valid channel id' do
      expect(response[:channel_id]).to eq "UC_x5XG1OV2P6uZZ5FSM9Ttw"
    end
  end

  private

  def channel_response
    response = File.read("spec/fixtures/response.json")
    JSON.parse(response)
  end
end
