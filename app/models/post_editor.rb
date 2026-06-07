class PostEditor < ApplicationRecord
  belongs_to :post
  
  # Explicitly state that editor points back to the User class
  belongs_to :editor, class_name: "User", foreign_key: "editor_id"
end