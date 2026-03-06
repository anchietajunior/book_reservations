class ReservationsController < ApplicationController
  before_action :set_reservation, only: %i[ show update destroy ]


  # GET /reservations
  def index
    @reservations = Reservation.includes(:book).all

    # Add pagination
    # Auth
    # strong params
    # .select AR all the fields
    #
    # Let's make our database queries the best we can
    # Let's make sure our infra has enought power to deliver to customer what they want (vertically, hozintally)
    # Let's make sure we can use some cache approach

    render json: @reservations
  end

  # GET /reservations/1
  def show
    render json: @reservation
  end

  # POST /reservations
  def create
    @reservation = Reservation.new(reservation_params)

    if @reservation.save
      render json: @reservation, status: :created, location: @reservation
    else
      render json: @reservation.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /reservations/1
  def update
    if @reservation.update(reservation_params)
      render json: @reservation
    else
      render json: @reservation.errors, status: :unprocessable_content
    end
  end

  # DELETE /reservations/1
  def destroy
    @reservation.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_reservation
      @reservation = Reservation.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def reservation_params
      params.expect(reservation: [ :book_id, :email, :status ])
    end
end
