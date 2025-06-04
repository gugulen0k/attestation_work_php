class Question < ApplicationRecord
  has_many :answers, dependent: :destroy
  accepts_nested_attributes_for :answers, allow_destroy: true

  validates :content, presence: true
  validates :question_type, presence: true, inclusion: { in: %w[single multiple] }

  def single_choice?
    question_type == 'single'
  end

  def multiple_choice?
    question_type == 'multiple'
  end
end
