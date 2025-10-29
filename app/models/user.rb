class User < ApplicationRecord
    has_many :tweets
    
    has_secure_password
    
    validates :uid, presence: true, uniqueness: true 
    validates :password, length: { minimum: 6 }, if: :new_record?
    
end
