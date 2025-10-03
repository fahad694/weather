require "httparty"

class MeteoForecastApi
  include HTTParty
  base_uri "https://api.open-meteo.com/v1"

  def self.fetch_forecast(latitude, longitude)
    begin
      response = get("/forecast", query: { latitude: latitude, longitude: longitude, daily: "temperature_2m_max,temperature_2m_min", timezone: "auto", forecast_days: 7 })

      if response.present? && response.success?
        data = response.parsed_response

        if data.present?
          {
            dates: data["daily"]["time"],
            max_temps: data["daily"]["temperature_2m_max"],
            min_temps: data["daily"]["temperature_2m_min"]
          }
        end
      else
        Rails.logger.error("Meteo API error: #{response.code} - #{response.message}")
        nil
      end
    rescue HTTParty::Error => e
      Rails.logger.error("Meteo API error: #{e.message}")
      nil
    rescue StandardError => e
      Rails.logger.error("Unexpected error: #{e.message}")
      nil
    end
  end
end
