class RoomsController < ApplicationController
  # ログインしていない場合はログイン画面へ（以前ApplicationControllerで作ったもの等）
  before_action :authenticate_user
  before_action :set_room, only: [:show, :edit, :update, :destroy]

  def index
    @rooms = current_user.rooms
  end


  def new
    @room = Room.new
  end

  def create
    @room = current_user.rooms.build(room_params)
    if @room.save
      redirect_to room_path(@room), notice: "施設を登録しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @room = Room.find(params[:id])
  end

  def destroy
    @room = current_user.rooms.find(params[:id])
    @room.destroy
    redirect_to rooms_path, notice: "施設を削除しました", status: :see_other
  end

  def edit
    # @room は set_room で取得済み
  end

  def update
    if @room.update(room_params)
      redirect_to room_path(@room), notice: "施設情報を更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def search
    # エリア検索（住所対象）
    @area = params[:area]
    # フリーワード検索（施設名・詳細対象）
    @keyword = params[:keyword]

    # 初期状態は全件
    @rooms = Room.all

    # エリアが選択されていればあいまい検索
    if @area.present?
      @rooms = @rooms.where("address LIKE ?", "%#{@area}%")
    end

    # フリーワードがあれば施設名か詳細であいまい検索
    if @keyword.present?
      @rooms = @rooms.where("name LIKE ? OR introduction LIKE ?", "%#{@keyword}%", "%#{@keyword}%")
    end

    @count = @rooms.count
  end




  private

  def set_room
    # 自分が作成した施設のみ編集・更新できるように制限
    @room = current_user.rooms.find(params[:id])
  end

  def room_params
    params.require(:room).permit(:name, :introduction, :price, :address, :room_image)
  end

  def authenticate_user
    unless logged_in?
      redirect_to login_path, alert: "ログインしてください"
    end
  end
end
