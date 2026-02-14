class PostsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_categories, only: [:index, :new, :create]

  def index
    @posts = Post.includes(:user, :category).order(created_at: :desc)

    if params[:query].present?
      q = "%#{params[:query]}%"
      @posts = @posts.where("title ILIKE ? OR body ILIKE ?", q, q)
    end

    if params[:category_id].present?
      @posts = @posts.where(category_id: params[:category_id])
    end
  end

  def new
    @post = Post.new
  end

  def create
    @post = current_user.posts.build(post_params)

    if @post.save
      redirect_to root_path, notice: "Post created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    post = Post.find(params[:id])
    return redirect_to root_path, alert: "Not allowed" unless post.user == current_user

    post.destroy
    redirect_to root_path, notice: "Post deleted"
  end

  private

  def set_categories
    @categories = Category.all
  end

  def post_params
    params.require(:post).permit(:title, :body, :category_id)
  end
end
