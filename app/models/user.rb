class User < ApplicationRecord
    has_secure_password
    validates_uniqueness_of :email, :username
    validate :username_cannot_be_user
    before_validation :titleize_username
    after_validation :log_errors
    before_create :before_create_callback
    around_create :log_creation
    after_create :send_welcome_email
    before_save :before_save_callback
    after_save :after_save_callback
    before_update :before_update_callback
    around_update :log_updating
    after_update :after_update_callback
    before_destroy :print_msg
    around_destroy :log_destroy_operation
    after_destroy :notify_users
    after_commit :after_commit_callback
    after_rollback :log_rollback_event
    

    after_find do |user|
        Rails.logger.info("you have found an object")
    end

    after_touch do |user|
        Rails.logger.info("you have touched an object")
    end

    has_many :posts

    private 
    def titleize_username
        self.username = username.downcase.titleize if username.present?
        Rails.logger.info("Username titleized to #{username}" )
    end

    def log_errors 
        if errors.any?
            Rails.logger.error("validation failed: #{errors.full_messages.join(',')}")
        end
    end

    def before_create_callback
        Rails.logger.info("before create callback")
    end

    def log_creation
        Rails.logger.info("creating user with email: #{email} ")
        yield
        Rails.logger.info("user created with email: #{email}")
    end

    def send_welcome_email
        Rails.logger.info("User welcome email sent to: #{email} ")
    end

    def before_update_callback
        Rails.logger.info("this is before update callback")
    end

    def log_updating
        Rails.logger.info("updating user")
        yield
        Rails.logger.info("user updated")
    end

    def after_update_callback
        Rails.logger.info("after update callback")
    end

    def print_msg
        Rails.logger.info("before delete user")
    end

    def log_destroy_operation
        Rails.logger.info("About to destroy user with ID #{id}")
        yield
        Rails.logger.info("User with ID #{id} destroyed successfully")
    end

    def notify_users
        Rails.logger.info("notification sent to other users")
    end

    def after_commit_callback
        Rails.logger.info("this is after commit callback")
    end

    def log_rollback_event
        Rails.logger.info("this is after rollback callback")
    end

    def before_save_callback
        Rails.logger.info("this is before save callback")
    end

    def after_save_callback
        Rails.logger.info("this is after save callback")
    end

    def username_cannot_be_user
        if self.username == "User"
            self.errors.add(:username,"you cannot give user as username")
        end
    end


end
