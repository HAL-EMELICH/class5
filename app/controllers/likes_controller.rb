class LikesController < ApplicationController
  
  # いいねを作成 (POST /likes)
  def create
    # 1. パラメータからいいね対象のツイートIDを取得
    tweet = Tweet.find_by(id: params[:tweet_id]) 
    user = User.find_by(id: session[:user_id])
    
    # 2. ユーザーとツイートが存在し、かつまだいいねをしていないかを確認
    if user && tweet && !user.like_tweets.exists?(tweet.id)
      # 3. Likeレコードを作成して保存
      like = Like.new(user_id: user.id, tweet_id: tweet.id)
      
      if like.save
        redirect_to root_path, notice: "いいねしました！" 
      else
        # 主に app/models/like.rb の uniqueness バリデーションに引っかかった場合
        redirect_to root_path, alert: "いいねに失敗しました (すでにいいね済み、またはエラー)。"
      end
    elsif !user
      redirect_to login_path, alert: "ログインしてください。"
    else
      redirect_to root_path, alert: "いいね対象のツイートが見つからないか、すでにいいね済みです。"
    end
  end

  # いいねを削除 (DELETE /likes/:id)
  def destroy
    tweet = Tweet.find(params[:id])
    user = User.find_by(id: session[:user_id])
    
    if user
      like = Like.find_by(user_id: user.id, tweet_id: tweet.id)
      if like&.destroy
        # 成功メッセージを追加
        redirect_to root_path, notice: "いいねを削除しました。"
      else
        # 失敗メッセージを追加
        redirect_to root_path, alert: "いいねの削除に失敗しました。"
      end
    else
      redirect_to login_path, alert: "ログインしてください。"
    end
  end
end