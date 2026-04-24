class ReservationsController < ApplicationController
  before_action :authenticate_user
  before_action :set_reservation, only: [:edit, :update, :destroy]

  def new
    # 再予約リンクや詳細画面からの room_id を取得
    if params[:room_id]
      @room = Room.find(params[:room_id])
      @reservation = Reservation.new(room_id: @room.id)
    else
      redirect_to root_path, alert: "施設を選択してください"
    end
  end

  def create
    @reservation = current_user.reservations.build(reservation_params)
    if @reservation.save
      redirect_to reservations_path, notice: "予約が確定しました"
    else
      # 失敗時は予約フォームを再表示するためにroom情報を再取得
      @room = Room.find(params[:reservation][:room_id])
      render :new, status: :unprocessable_entity
    end
  end

  def index
    # 自分の予約一覧を新しい順に表示
    @reservations = current_user.reservations.includes(:room).order(created_at: :desc)
  end

  def destroy
    @reservation = current_user.reservations.find(params[:id])
    @reservation.destroy
    redirect_to reservations_path, notice: "予約を取り消しました", status: :see_other
  end

  def edit
    @room = @reservation.room
  end

  def update
    if @reservation.update(reservation_params)
      redirect_to reservations_path, notice: "予約内容を更新しました"
    else
      @room = @reservation.room
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_reservation
    @reservation = current_user.reservations.find(params[:id])
  end

  def reservation_params
    params.require(:reservation).permit(:start_date, :end_date, :person_count, :room_id)
  end

  def authenticate_user
    redirect_to login_path, alert: "予約にはログインが必要です" unless logged_in?
  end
end
