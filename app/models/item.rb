class Item < ApplicationRecord
  belongs_to :genre
  has_many :cart_items
  has_one_attached :image

  validates :name, presence: true
  validates :introduction, presence: true
  validates :price, presence: true,
                    numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  def with_tax_price
    price * 110 / 100
  end
end