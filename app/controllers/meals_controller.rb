class MealsController < ApplicationController
  # GET / or /meals?s=chicken
  def index
    # require a parameter to narrow results - we use params[:s]
    @query = params[:s].to_s.strip
    if @query.present?
      @meals = Meal.search_by_name(@query)
    else
      @meals = []
      flash.now[:alert] = "Please provide a search parameter (use ?s=ingredient_or_name)."
    end
  end

  # GET /meals/:id
  def show
    @meal = Meal.find_by_id(params[:id])
    unless @meal
      redirect_to root_path, alert: "Meal not found"
    end
  end
end