class Spot < ApplicationRecord
  belongs_to :user
  belongs_to :genre

  validates :title, presence: true
  validates :work_name, presence: true
  validates :body, presence: true
  validates :address, presence: true
end
