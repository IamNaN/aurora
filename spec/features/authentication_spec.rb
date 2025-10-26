# frozen_string_literal: true

require "rails_helper"

describe "Authentication", type: :feature do
  describe "Sign in" do
    let(:user) { credential.person }
    let(:credential) { FactoryBot.create(:credential) }

    it "signs in valid user" do
      visit sign_in_path

      fill_in "Email", with: credential.identifier
      fill_in "Password", with: credential.challenge
      click_button "Sign in"

      expect(page.current_path).to eq organizations_path
      expect(page.get_rack_session_key("user_id")).to eq(user.id)
    end

    it "redirects invalid credentials" do
      visit sign_in_path

      fill_in "Email", with: credential.identifier
      fill_in "Password", with: "fakepassword"
      click_button "Sign in"

      expect(page.current_path).to eq sign_in_path
      expect { page.get_rack_session_key("user_id") }.to raise_error
    end
  end
end
