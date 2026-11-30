ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

module ActiveSupport
  class TestCase
    # Los hilos permiten ejecutar las pruebas en paralelo también en Windows.
    parallelize(workers: :number_of_processors, with: :threads)

    fixtures :all
  end
end
