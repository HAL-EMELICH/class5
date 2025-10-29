class TweetsController < ApplicationController
  def create
    # ログイン中のユーザーを取得
    user = User.find_by(id: session[:user_id])
    
    # ユーザーがログインしていない場合はエラーやリダイレクトで対応するのが一般的ですが、
    # ここではログイン中の前提で進めます。
    
    if user
      # ログイン中のユーザーに紐づけてツイートを新規作成
      tweet = user.tweets.new(tweet_params)
      
      if tweet.save
        redirect_to root_path, notice: "ツイートを投稿しました"
      else
        # エラー処理。通常はtop#mainを再レンダリングします
        flash[:alert] = "ツイートの投稿に失敗しました"
        redirect_to root_path
      end
    else
      # ログインしていない場合はログイン画面にリダイレクト
      redirect_to login_path, alert: "ログインしてください"
    end
  end
  
  def destroy
    tweet = Tweet.find(params[:id])
    
    if tweet.user_id == session[:user_id]
      tweet.destroy
      # 成功メッセージを追加
      redirect_to root_path, notice: "ツイートを削除しました"
    else
      # 失敗メッセージを追加
      redirect_to root_path, alert: "他のユーザーのツイートは削除できません"
    end
  rescue ActiveRecord::RecordNotFound
    redirect_to root_path, alert: "指定されたツイートは見つかりません"
  end

  private
  
  # Strong Parameters の定義
  def tweet_params
    params.require(:tweet).permit(:message)
  end
end