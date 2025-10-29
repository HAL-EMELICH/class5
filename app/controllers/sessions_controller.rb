class SessionsController < ApplicationController
  
  def new
    # ログインフォームを表示するだけなので、処理は不要
  end

  def create
    # 1. ユーザーIDでユーザーを検索
    user = User.find_by(uid: params[:uid])

    # 2. ユーザーが存在し、かつパスワードが一致するかを検証
    if user && user.authenticate(params[:pass])
      # 認証成功
      
      # 3. セッションにユーザーIDを保存し、ログイン状態にする
      session[:user_id] = user.id
      
      # 4. ツイート一覧ページ (top#main) にリダイレクト
      redirect_to root_path, notice: "ログインしました"
    else
      # 認証失敗
      flash.now[:alert] = "ユーザーIDまたはパスワードが正しくありません"
      # フォームを再表示 (new.html.erbをレンダリング)
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    # ログアウト処理: セッションからユーザーIDを削除する
    session[:user_id] = nil
    
    # ログイン画面またはトップページにリダイレクトする
    redirect_to login_path, notice: "ログアウトしました"
  end
  
  def main
    # ログイン中のユーザーを取得
    @current_user = User.find_by(id: session[:user_id])
    
    # 全てのツイートを新しい順に取得
    @tweets = Tweet.all.order(created_at: :desc) 
    
    # 投稿フォーム用の空のTweetオブジェクトを用意
    @tweet = Tweet.new
  end
end