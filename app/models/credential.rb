class Credential < ApplicationRecord
  belongs_to :person
  has_secure_password :challenge, validations: false
end
