class Customer < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :addresses, dependent: :destroy
  has_many :cart_items, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  # is_active カラムが boolean 型の場合、Rails が自動的に is_active? メソッドを生成
  # 明示的に定義する場合は以下のように記述
  # def is_active?
  #   is_active
  # end
end