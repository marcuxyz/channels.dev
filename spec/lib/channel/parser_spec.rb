# frozen_string_literal: true

require 'json'

require_relative '../../../lib/channel/parser'

describe Channel::Parser do
  context '#parse' do
    let(:channel_mock) { channel_response }
    let(:response) { described_class.parse(channel_mock).to_dict }

    it 'parses channel data correctly' do
      expect(response[:title]).to eq 'Google for Developers'
      expect(response[:description]).to eq "Subscribe to join a community of creative developers and learn the latest in Google technology — from AI and cloud, to mobile and web.\n\nExplore more at developers.google.com\n\n"
      expect(response[:thumbnail_url]).to eq 'https://yt3.ggpht.com/2eI1TjX447QZFDe6R32K0V2mjbVMKT5mIfQR-wK5bAsxttS_7qzUDS1ojoSKeSP0NuWd6sl7qQ=s88-c-k-c0x00ffffff-no-rj'
      expect(response[:subscriber_count]).to eq '2.5M subscribers'
      expect(response[:video_count]).to eq 6741
      expect(response[:custom_url]).to eq '@googledevelopers'
      expect(response[:country]).to eq 'US'
      expect(response[:channel_id]).to eq 'UC_x5XG1OV2P6uZZ5FSM9Ttw'
    end

    it 'raises ArgumentError when required keys are missing' do
      data = { 'items' => [{}] }
      expect { described_class.new(data) }.to raise_error(ArgumentError, "Data doesn't contain required key: snippet")
    end
  end

  private

  def channel_response
    response = File.read('spec/fixtures/response.json')
    JSON.parse(response)
  end
end
