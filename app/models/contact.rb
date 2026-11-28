require "uri"

class Contact < ApplicationRecord
  validates :name, :email, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true

  def self.search(term)
    return all if term.blank?

    pattern = "%#{sanitize_sql_like(term)}%"
    where("name ILIKE :pattern OR email ILIKE :pattern", pattern: pattern)
  end
end
