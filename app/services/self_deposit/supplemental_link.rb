# frozen_string_literal: true

module SelfDeposit
  # A Supplemental Material (`related_datasets`) value is stored as a single string:
  # the URL, optionally followed by whitespace and a title. URLs cannot contain
  # unencoded whitespace, so the first whitespace separates the two parts.
  # Values saved before titles existed are just the URL and parse with an empty title.
  #
  # @example
  #   SupplementalLink.parse('https://example.com/data.csv Raw survey data')
  #   # => #<struct url="https://example.com/data.csv", title="Raw survey data">
  SupplementalLink = Struct.new(:url, :title) do
    def self.parse(value)
      url, title = value.to_s.strip.split(/\s+/, 2)
      return new('', value.to_s.strip) unless url&.match?(%r{\Ahttps?://}i)

      new(url, title.to_s.strip)
    end

    def link?
      url.present?
    end

    def label
      title.presence || url
    end
  end
end
