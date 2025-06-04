# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Create admin user
Admin.create!(
  email: 'test@mail.com',
  password: 'password123',
  password_confirmation: 'password123'
)

# Create questions and answers
questions_data = [
  {
    content: "What is the capital of France?",
    question_type: "single",
    answers: [
      { content: "London", is_correct: false },
      { content: "Paris", is_correct: true },
      { content: "Berlin", is_correct: false },
      { content: "Madrid", is_correct: false }
    ]
  },
  {
    content: "Which of the following are programming languages?",
    question_type: "multiple",
    answers: [
      { content: "Ruby", is_correct: true },
      { content: "Python", is_correct: true },
      { content: "HTML", is_correct: false },
      { content: "CSS", is_correct: false }
    ]
  },
  {
    content: "What is 2 + 2?",
    question_type: "single",
    answers: [
      { content: "3", is_correct: false },
      { content: "4", is_correct: true },
      { content: "5", is_correct: false },
      { content: "6", is_correct: false }
    ]
  }
]

questions_data.each do |question_data|
  question = Question.create!(
    content: question_data[:content],
    question_type: question_data[:question_type]
  )

  question_data[:answers].each do |answer_data|
    question.answers.create!(answer_data)
  end
end
