class ContactsController < ApplicationController
  before_action :authenticate_user!

  def index
    @users = User.where.not(id: current_user.id).order(:email)
    @my_contacts = current_user.contact_users.order(:email)
  end

  def create
    contact_user = User.find(params[:contact_user_id])
    current_user.contacts.create!(contact_user: contact_user)
    redirect_to contacts_path, notice: "Contact added!"
  rescue ActiveRecord::RecordInvalid
    redirect_to contacts_path, alert: "Already in your contacts."
  end

  def destroy
    contact = current_user.contacts.find_by!(contact_user_id: params[:id])
    contact.destroy
    redirect_to contacts_path, notice: "Contact removed!"
  end
end
