class HelpCenter < ApplicationRecord
  geocoded_by :address
  after_validation :geocode, if: ->(obj) { obj.address.present? and obj.address_changed? }
  validates :name, presence: true
  validates :address, presence: true
  validates :phone, presence: true
  validates :contact_name, presence: true
  validates :description, presence: true
end
