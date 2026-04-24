class SessionsController < ApplicationController
  # ログイン画面(new)とログイン処理(create)にアクセス制限をかける
  before_action :redirect_if_logged_in, only: [:new, :create]
  
  def new
    # ログイン画面を表示
  end

  def create
    user = User.find_by(email: params[:session][:email])
    # authenticateはhas_secure_passwordが提供するメソッド
    if user && user.authenticate(params[:session][:password])
      session[:user_id] = user.id
      redirect_to root_path, notice: "ログインしました"
    else
      flash.now[:alert] = "メールアドレスまたはパスワードが正しくありません"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: "ログアウトしました", status: :see_other
  end
end
