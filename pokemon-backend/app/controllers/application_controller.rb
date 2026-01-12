class ApplicationController < ActionController::API
  def authenticate_request
    header = request.headers['Authorization']
    token = header.split(' ').last if header.present?

    decoded = JwtService.decode(token)

    unless decoded
      render json: { error: 'Unauthorized' }, status: :unauthorized
    end
  end
end
