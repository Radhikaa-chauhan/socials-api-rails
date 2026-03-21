class User < ApplicationRecord
  has_secure_password
  validates_uniqueness_of :email, :username

  def as_json(options = nil)
    super(options).except("password_digest", "created_at", "updated_at")
  end
end
