class Admin::DashboardController < Admin::BaseController
  def index
    @test_results = TestResult.order(created_at: :desc).all
    @average_score = TestResult.average(:score)&.round(2) || 0
    @average_percentage = TestResult.average(:percentage)&.round(2) || 0
  end
end
