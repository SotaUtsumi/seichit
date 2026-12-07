class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user, only: [:show, :edit, :update, :destroy]
  before_action :ensure_correct_user, only: [:edit, :update, :destroy]

  def mypage
    @user = current_user
    @spots = @user.spots.order(created_at: :desc)
  end

  def show
    @spots = @user.spots.order(created_at: :desc)
  end

  def edit
  end

  def update
    if @user.update(user_params)
      redirect_to mypage_path, notice: "ユーザー情報を更新しました。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @user.destroy
    reset_session
    redirect_to new_user_registration_path, notice: "退会処理が完了しました。", status: :see_other
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def ensure_correct_user
    unless @user == current_user
      redirect_to mypage_path, alert: "他のユーザーの情報は編集・削除できません。"
    end
  end

  def user_params
    params.require(:user).permit(:name, :email, :introduction)
  end
end
