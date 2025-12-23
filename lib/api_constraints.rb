# frozen_string_literal: true

class ApiConstraints
  attr_accessor :options, :version, :default

  def initialize(options)
    @version = options[:version]
    @default = options[:default]
  end

  def match?(request)
    @default || request.headers['Accept'].include?("application/localhost/v#{@version}")
  end
end
