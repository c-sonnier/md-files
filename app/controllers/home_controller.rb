class HomeController < ApplicationController
  def index
    @categories = Category.ordered
    @recent_files = MdFile.includes(:user, :category).recent.limit(10)
    @popular_files = MdFile.includes(:user, :category).popular.limit(10)
  end
end
