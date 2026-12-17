# frozen_string_literal: true
module Hyrax
  module Renderers
    # Renders Supplemental Material (`related_datasets`) values as links in a new tab,
    # using the optional title as the link text and falling back to the raw URL.
    class SupplementalLinkAttributeRenderer < ExternalLinkAttributeRenderer
      private

      def li_value(value)
        link = SelfDeposit::SupplementalLink.parse(value)
        return super unless link.link?

        "&nbsp;#{link_to(link.label, link.url, target: '_blank', rel: 'noopener noreferrer')}"
      end
    end
  end
end
