class AddPasswordDigestToUsers < ActiveRecord::Migration[7.0]
  def change
    # 新しいカラムを追加
    add_column :users, :password_digest, :string
    
    # 以前のパスワードカラムを削除
    remove_column :users, :pass, :string 
  end
end