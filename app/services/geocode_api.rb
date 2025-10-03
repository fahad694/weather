require 'httparty'

class GeocodeApi
  include HTTParty
  base_uri "https://geocode.maps.co"

  def self.latitude_longitude_coordinates(city, state)
    api_key = ENV["GEOCODE_API_KEY"]
    return nil unless api_key

    begin
      response = get('/search', query: { q: "#{city},#{state}", format: 'json', limit: 1, api_key: api_key })
      if response.success?
        data =  response.parsed_response
        if data.is_a?(Array) && !data.empty?
          { latitude: data.first["lat"].to_f, longitude: data.first["lon"].to_f }
        else
          Rails.logger.error("No results for #{city}, #{state}")
          nil
        end
      else
        Rails.logger.error("Api errorr #{response.code}")
        nil
      end
    rescue HTTParty::Error => e
      Rails.logger.error("Geocode API error: #{e.message}")
      nil
    rescue StandardError => e
      Rails.logger.error("Unexpected error: #{e.message}")
      nil
    end
  end
end