# frozen_string_literal: true
require 'rails_helper'

RSpec.describe 'records/edit_fields/_title.html.erb', type: :view do
  let(:form) { PublicationForm.new(Publication.new(title:)) }
  let(:page) do
    render inline: "<%= simple_form_for(form, url: '/concern/publications') { |f| render 'records/edit_fields/title', f: f } %>",
           locals: { form: }
    Capybara::Node::Simple.new(rendered)
  end

  context 'with one title' do
    let(:title) { ['Fine-mapping genomic loci refines bipolar disorder risk genes'] }

    it 'renders a single required Title input that submits as the title array' do
      inputs = page.all('input[name="publication[title][]"]')

      expect(inputs.size).to eq 1
      expect(inputs.first.value).to eq 'Fine-mapping genomic loci refines bipolar disorder risk genes'
      expect(inputs.first[:required]).to be_present
    end

    it 'does not offer to add another title' do
      expect(page).not_to have_button(text: /Add another Title/i)
    end
  end

  context 'with a record saved with several titles' do
    let(:title) { ['Author Correction', 'Fine-mapping genomic loci refines bipolar disorder risk genes'] }

    it 'joins them into the one input so saving does not drop any' do
      expect(page.find('input[name="publication[title][]"]').value)
        .to match(/\A(Author Correction: Fine-mapping .*|Fine-mapping .*: Author Correction)\z/)
    end
  end

  context 'with no title yet' do
    let(:title) { [] }

    it 'renders an empty Title input' do
      expect(page.find('input[name="publication[title][]"]').value.to_s).to eq ''
    end
  end
end
