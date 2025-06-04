class TestResult < ApplicationRecord
  validates :user_name, presence: true, 
                       length: { minimum: 2, maximum: 50 },
                       format: { with: /\A[a-zA-Z0-9\s\-]+\z/, 
                                message: "can only contain letters, numbers, spaces, and hyphens" }
  validates :score, presence: true, 
                   numericality: { only_integer: true, 
                                 greater_than_or_equal_to: 0 }
  validates :percentage, presence: true, 
                        numericality: { greater_than_or_equal_to: 0, 
                                      less_than_or_equal_to: 100 }

  def self.average_score
    average(:score)
  end

  def self.average_percentage
    average(:percentage)
  end

  after_create :log_result

  private

  def log_result
    Rails.logger.info "Test result created: #{attributes.inspect}"
  end
end
