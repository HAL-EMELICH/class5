class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    
    # ユーザーID重複チェックなどが自動で行われる
    if @user.save
      # 登録成功後、自動でログイン状態にする
      session[:user_id] = @user.id
      
      # ツイート一覧ページ (top#main) へリダイレクト
      redirect_to root_path, notice: "ユーザー登録が完了しました。ようこそ！"
    else
      # 登録失敗 (バリデーションエラー)
      render :new, status: :unprocessable_entity
    end
  end
  
  private

  # Strong Parameters の定義
  def user_params
    params.require(:user).permit(:uid, :password, :password_confirmation)
  end
end
