module Admin
  class MdFilesController < BaseController
    def index
      @pagy, @md_files = pagy(:offset, MdFile.includes(:user, :category).order(created_at: :desc), limit: 25)
    end

    def destroy
      @md_file = MdFile.find(params[:id])
      @md_file.destroy
      redirect_to admin_md_files_path, notice: "File deleted."
    end
  end
end
