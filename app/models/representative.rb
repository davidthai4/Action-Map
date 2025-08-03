# frozen_string_literal: true

class Representative < ApplicationRecord
  has_many :news_items, dependent: :delete_all

  def self.civic_api_to_representative_params(rep_info)
    reps = []

    rep_info.officials.each_with_index do |official, index|
      ocdid_temp = ''
      title_temp = ''

      rep_info.offices.each do |office|
        if office.official_indices.include? index
          title_temp = office.name
          ocdid_temp = office.division_id
        end
      end

      rep = Representative.find_or_create_by!({ name: official.name, ocdid: ocdid_temp,
          title: title_temp, contact_address: get_address(official), political_party: official.party,
        photo: get_photo(official) })
      reps.push(rep)
    end

    reps
  end

  def self.get_address(official)
    address = ''
    unless official.address.nil?
      add = official.address[0]
      address = "#{street_helper(add)}#{add.city}, #{add.state}, #{add.zip}"
    end
    address
  end

  def self.street_helper(add)
    street = "#{add.line1}\n"
    street += "#{add.line2}\n" unless add.line2.nil?
    street += "#{add.line2}\n" unless add.line3.nil?
    street
  end

  def self.get_photo(official)
    photo = official.photo_url
    photo.presence || 'https://i.pinimg.com/originals/0d/64/98/0d64989794b1a4c9d89bff571d3d5842.jpg'
  end
end
