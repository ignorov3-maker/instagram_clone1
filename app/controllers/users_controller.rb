class UsersController < ApplicationController
  before_action :authenticate_user!
  
  def show
    @user = User.find_by(username: params[:username]) || User.find(params[:id])
    @posts = @user.posts.order(created_at: :desc)
  end
  
  def edit
    @user = current_user
  end
  
  def update
    @user = current_user
    if @user.update(user_params)
      redirect_to profile_path(@user.username), notice: 'Профиль обновлен!'
    else
      render :edit
    end
  end
  
  private
  
  def user_params
    params.require(:user).permit(:name, :bio, :website, :avatar)
  end
end