# app/controllers/posts_controller.rb
class PostsController < ApplicationController
  
  #  GET /posts
  def index
    @posts = Post.all
  end

  # 2. GET /posts/:id
  def show
    @post = Post.find(params[:id])
  end

end