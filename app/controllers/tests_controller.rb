class TestsController < ApplicationController
  def new
    @questions = Question.includes(:answers).all
  end

  def create
    @test_result = TestResult.new(
      user_name: params[:user_name],
      score: calculate_score(params[:answers]),
      percentage: calculate_percentage(params[:answers])
    )

    if @test_result.save
      redirect_to test_path(@test_result), notice: 'Test completed successfully!'
    else
      Rails.logger.error "Failed to save test result: #{@test_result.errors.full_messages.join(', ')}"
      flash[:alert] = "There was an error saving your test result. Please try again."
      redirect_to new_test_path
    end
  end

  def show
    @test_result = TestResult.find(params[:id])
  end

  private

  def calculate_score(answers)
    return 0 if answers.blank?

    score = 0
    answers.each do |question_id, answer_ids|
      question = Question.find(question_id)
      correct_answers = question.answers.where(is_correct: true).pluck(:id).map(&:to_s)
      
      if question.single_choice?
        score += 1 if correct_answers.include?(answer_ids)
      else
        user_answers = Array(answer_ids)
        score += 1 if user_answers.sort == correct_answers.sort
      end
    end
    score
  end

  def calculate_percentage(answers)
    return 0 if answers.blank?
    
    total_questions = Question.count
    score = calculate_score(answers)
    ((score.to_f / total_questions) * 100).round(2)
  end
end
