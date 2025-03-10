class UserService
  def self.find_or_create(name, email)
    email = email.downcase
    user = User.find_by(email: email)

    unless user
      user = User.create!(name: name, email: email)
      NotificationMailer.welcome_email(user).deliver_now
    end

    user
  rescue ActiveRecord::RecordInvalid => e
    Rails.logger.error("User creation failed: #{e.message}")
    nil
  end
end
