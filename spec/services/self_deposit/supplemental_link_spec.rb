# frozen_string_literal: true
require 'rails_helper'

RSpec.describe SelfDeposit::SupplementalLink do
  describe '.parse' do
    it 'splits the URL from the title at the first whitespace' do
      link = described_class.parse('https://example.com/data.csv  Raw survey data, 2024 ')

      expect(link.url).to eq('https://example.com/data.csv')
      expect(link.title).to eq('Raw survey data, 2024')
      expect(link.label).to eq('Raw survey data, 2024')
    end

    it 'treats a value saved before titles existed as a URL without a title' do
      link = described_class.parse('http://www.ncbi.nlm.nih.gov/pmc/articles/PMC4863472/bin/NIHMS781177-supplement-Suppl.pdf')

      expect(link).to be_link
      expect(link.title).to eq('')
      expect(link.label).to eq('http://www.ncbi.nlm.nih.gov/pmc/articles/PMC4863472/bin/NIHMS781177-supplement-Suppl.pdf')
    end

    it 'does not treat a value that does not start with an http(s) URL as a link' do
      link = described_class.parse('A Dataset')

      expect(link).not_to be_link
      expect(link.label).to eq('A Dataset')
    end

    it 'does not treat other URL schemes as links' do
      expect(described_class.parse('javascript:alert(1) Click me')).not_to be_link
    end
  end
end
