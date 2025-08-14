# frozen_string_literal: true

class Restaurant < ApplicationRecord
  validates :name, :address, :phone_number, :category, presence: true
  LIST = %w[chinese italian japanese french belgian].freeze
  validates :category, inclusion: { in: LIST }
  has_many :reviews, dependent: :destroy
end
