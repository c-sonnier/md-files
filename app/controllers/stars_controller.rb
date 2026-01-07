class StarsController < ApplicationController
  before_action :require_authentication

  def create
    @md_file = MdFile.find(params[:md_file_id])
    @star = current_user.stars.build(md_file: @md_file)

    if @star.save
      respond_to do |format|
        format.html { redirect_back fallback_location: @md_file }
        format.turbo_stream
      end
    else
      redirect_back fallback_location: @md_file, alert: "Could not star this file."
    end
  end

  def destroy
    @star = current_user.stars.find(params[:id])
    @md_file = @star.md_file
    @star.destroy

    respond_to do |format|
      format.html { redirect_back fallback_location: @md_file }
      format.turbo_stream
    end
  end
end
