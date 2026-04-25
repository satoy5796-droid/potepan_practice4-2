class UsersController < ApplicationController
  # 新規登録画面(new)と登録処理(create)にアクセス制限をかける
  before_action :redirect_if_logged_in, only: [:new, :create]
  before_action :set_user, only: [:show, :edit, :update, :profile_show, :profile_edit, :profile_update]
  
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      # 登録成功後、そのままログイン状態にする
      session[:user_id] = @user.id
      redirect_to root_path, notice: "ユーザー登録が完了しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  def edit
  end

  def update
    if @user.update(account_params)
      redirect_to user_path(@user), notice: "アカウント情報を更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def profile_show
    @user = current_user
  end

  def profile_edit
    @user = current_user
  end

  def profile_update
    if @user.update(profile_params)
      redirect_to profile_show_user_path(@user), notice: "プロフィールを更新しました"
    else
      render :profile_edit, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = current_user # ログイン中のユーザーを対象にする

    if @user.nil?
      redirect_to login_path, alert: "ログインが必要です"
    end
  end

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end

  def account_params
    # パスワードを更新する場合も含む
    params.require(:user).permit(:email, :password, :password_confirmation)
  end

  def profile_params
    # アイコン画像、名前、自己紹介を許可
    params.require(:user).permit(:name, :introduction, :icon_image)
  end
end
