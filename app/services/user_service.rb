class UserService
  def self.find_or_create_user(name, email)
    user = User.find_by(email: email.downcase)
    return user if user

    user = User.new(name: name, email: email.downcase)
    if user.save
      NotificationMailer.welcome_email(user).deliver_now
    end
    user
  end
end
