class User < ApplicationRecord
    has_many :creator, class_name: "Post", foreign_key: "user_id", dependent: :destroy

    # Many-to-Many relationship 
  has_many :post_editors, foreign_key: "editor_id", dependent: :destroy
  has_many :edited_posts, through: :post_editors, source: :post
end
