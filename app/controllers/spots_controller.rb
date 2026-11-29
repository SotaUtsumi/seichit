class SpotsController < ApplicationController
before_action :authenticate_user!, except: [:index, :show]
  before_action :set_spot, only: [:show, :edit, :update, :destroy]
  before_action :ensure_correct_user, only: [:edit, :update, :destroy]

  def index
    @spots = Spot.all.order(created_at: :desc)
  end

  def show
  end

  def new
    @spot = Spot.new
  end

  def create
    @spot = current_user.spots.new(spot_params)
    if @spot.save
      redirect_to spot_path(@spot), notice: "聖地を投稿しました。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @spot.update(spot_params)
      redirect_to spot_path(@spot), notice: "聖地情報を更新しました。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @spot.destroy
    redirect_to spots_path, notice: "聖地を削除しました。", status: :see_other
  end

  private

  def set_spot
    @spot = Spot.find(params[:id])
  end

  def ensure_correct_user
    unless @spot.user == current_user
      redirect_to spots_path, alert: "他のユーザーの投稿は編集・削除できません。"
    end
  end

  def spot_params
    params.require(:spot).permit(:genre_id, :title, :work_name, :body, :address)
  end
end
