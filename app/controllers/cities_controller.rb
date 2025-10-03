class CitiesController < ApplicationController
  def index
    @cities = City.all
  end

  def forecast
    @city = City.find(params[:city_id])
    if @city.latitude.present? || @city.longitude.present?
      @forecast = MeteoForecastApi.fetch_forecast(@city.latitude, @city.longitude)
      render :forecast
    else
      redirect_to root_path, alert: "City does not have valid latitude and longitude."
    end
  end
end
