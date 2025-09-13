# frozen_string_literal: true

require 'json'

require_relative '../../../lib/channel/request'

describe Channel::Request do
  context '#format_handle' do
    let(:handle_with_prefix) { '@googlecreators' }
    let(:handle_without_prefix) { 'googlecreators' }

    it 'ensures the handle is formatted correctly with symbol' do
      request = described_class.new(handle_with_prefix)

      expect(request.handle).to eq '@googlecreators'
    end

    it 'ensures the handle is formatted correctly without symbol' do
      request = described_class.new(handle_without_prefix)

      expect(request.handle).to eq '@googlecreators'
    end
  end
end
