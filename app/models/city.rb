class City < ApplicationRecord
  validates :city, presence: true
  validates :state, presence: true
  before_validation :set_latitude_longitude, on: :create

  private

  def set_latitude_longitude
    latitude_longitude = GeocodeApi.latitude_longitude_coordinates(self.city, self.state)

    if latitude_longitude.present?
      self.latitude = latitude_longitude[:latitude]
      self.longitude = latitude_longitude[:longitude]
    else
      errors.add(:base, "Could not fetch latitude and longitude for the provided city and state.")
    end
  end
end
