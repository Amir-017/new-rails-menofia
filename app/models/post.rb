class Post < ApplicationRecord
  # Creator relation
  belongs_to :creator, class_name: "User", foreign_key: "user_id"

  # Editors relation (M:M)
  has_many :post_editors
  has_many :editors, through: :post_editors, source: :user
end