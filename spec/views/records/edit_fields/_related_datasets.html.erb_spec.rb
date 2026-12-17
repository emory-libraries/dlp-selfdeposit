# frozen_string_literal: true
require 'rails_helper'

RSpec.describe 'records/edit_fields/_related_datasets.html.erb', type: :view do
  let(:form) { PublicationForm.new(Publication.new(related_datasets:)) }
  let(:page) do
    render inline: "<%= simple_form_for(form, url: '/concern/publications') { |f| render 'records/edit_fields/related_datasets', f: f } %>",
           locals: { form: }
    Capybara::Node::Simple.new(rendered)
  end
  let(:rows) { page.all('#supplemental-links-container .supplemental-link') }

  context 'with saved links' do
    let(:related_datasets) { ['https://example.com/data.csv Raw survey data', 'https://example.com/figures.pdf', 'A Dataset'] }

    it 'prefills a URL and Title input pair for each link' do
      values = rows.map { |row| [row.find('.supplemental-link-url').value, row.find('.supplemental-link-title').value] }

      expect(values).to eq [['https://example.com/data.csv', 'Raw survey data'], ['https://example.com/figures.pdf', ''], ['A Dataset', '']]
    end

    it 'leaves the visible inputs unnamed so only the combined values are submitted' do
      expect(rows.first.all('input[name]')).to be_empty
    end
  end

  context 'without saved links' do
    let(:related_datasets) { [] }

    it 'shows one empty URL and Title input pair' do
      expect(rows.size).to eq 1
      expect(rows.first.find('.supplemental-link-url').value.to_s).to eq ''
    end
  end
end
