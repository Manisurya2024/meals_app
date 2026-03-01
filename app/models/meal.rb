# app/models/meal.rb
require 'httparty'

class Meal
  include HTTParty
  base_uri 'https://www.themealdb.com/api/json/v1/1'

  # Search by name (parameter 's' required by index)
  # Returns an array of meal hashes or [] if none
  def self.search_by_name(q)
    return [] if q.blank?
    res = get("/search.php", query: { s: q })
    if res.success? && res.parsed_response['meals']
      res.parsed_response['meals']
    else
      []
    end
  rescue StandardError => e
    Rails.logger.error("Meal.search_by_name error: #{e.message}")
    []
  end

  # Get details by id (returns a single hash or nil)
  def self.find_by_id(id)
    return nil if id.blank?
    res = get("/lookup.php", query: { i: id })
    if res.success? && res.parsed_response['meals']
      res.parsed_response['meals'].first
    else
      nil
    end
  rescue StandardError => e
    Rails.logger.error("Meal.find_by_id error: #{e.message}")
    nil
  end
end