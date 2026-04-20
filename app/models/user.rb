class User < ApplicationRecord
  # Creator (1:M)
  has_many :created_posts, class_name: "Post", foreign_key: "user_id"

  # Editor (M:M)
  has_many :post_editors
  has_many :edited_posts, through: :post_editors, source: :post
end