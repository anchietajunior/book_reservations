class Reservation < ApplicationRecord
  belongs_to :book

  enum :status, { reserved: "reserved", available: "available" }
end
