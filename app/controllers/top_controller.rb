class TopController < ApplicationController
  def main
    # ログイン中のユーザーを取得
    # もしここでエラーが出ると、@tweetsは定義されない
    @current_user = User.find_by(id: session[:user_id]) 
    
    # 全てのツイートを新しい順に取得 (この行が実行される必要がある)
    @tweets = Tweet.all.order(created_at: :desc) 
    
    # 投稿フォーム用の空のTweetオブジェクトを用意
    @tweet = Tweet.new
  end
end