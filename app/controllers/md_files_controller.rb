class MdFilesController < ApplicationController
  before_action :require_authentication, only: [:new, :create, :edit, :update, :destroy]
  before_action :set_md_file, only: [:show, :edit, :update, :destroy, :raw]
  before_action :authorize_owner, only: [:edit, :update, :destroy]

  def index
    scope = base_scope.includes(:user, :tags, :category).recent
    scope = scope.joins(:tags).where(tags: { name: params[:tag] }) if params[:tag].present?
    scope = scope.search(params[:q]) if params[:q].present?
    @pagy, @md_files = pagy(:offset, scope)
    @tags = Tag.joins(:md_files).merge(base_scope).distinct.popular.limit(20)
    preload_user_stars(@md_files)
  end

  def show
  end

  def raw
    render plain: @md_file.content, content_type: "text/plain"
  end

  def new
    @md_file = MdFile.new
  end

  def create
    @md_file = current_user.md_files.build(md_file_params)
    @md_file.category = current_category

    if @md_file.save
      update_tags
      redirect_to @md_file, notice: "File created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @md_file.update(md_file_params)
      update_tags
      redirect_to @md_file, notice: "File updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @md_file.destroy
    redirect_to md_files_path, notice: "File deleted successfully."
  end

  private

  def base_scope
    if current_category
      MdFile.where(category: current_category)
    else
      MdFile.all
    end
  end

  def set_md_file
    @md_file = base_scope.find(params[:id])
  end

  def authorize_owner
    unless @md_file.user == current_user || current_user&.admin?
      redirect_to @md_file, alert: "You are not authorized to perform this action."
    end
  end

  def md_file_params
    params.require(:md_file).permit(:title, :description, :content)
  end

  def update_tags
    return unless params[:md_file][:tag_list].present?

    tag_names = params[:md_file][:tag_list].split(",").map(&:strip).reject(&:blank?)
    tags = Tag.find_or_create_by_names(tag_names)
    @md_file.tags = tags
  end
end
