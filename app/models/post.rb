class Post < ApplicationRecord
  belongs_to :user
  # Many-to-Many relationship configuration
  has_many :post_editors, dependent: :destroy
  has_many :editors, through: :post_editors, source: :editor
end
 
