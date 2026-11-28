require "application_system_test_case"

class BrowserSessionTest < ApplicationSystemTestCase
  test "limpia las cookies y el almacenamiento al reiniciar la sesión" do
    visit root_path
    page.driver.browser.manage.add_cookie(name: "prueba", value: "presente")
    page.execute_script("localStorage.setItem('prueba', 'presente'); sessionStorage.setItem('prueba', 'presente')")

    assert_equal "presente", page.driver.browser.manage.cookie_named("prueba")[:value]
    assert_equal "presente", page.evaluate_script("localStorage.getItem('prueba')")
    assert_equal "presente", page.evaluate_script("sessionStorage.getItem('prueba')")

    Capybara.reset_sessions!
    visit root_path

    assert_nil page.driver.browser.manage.all_cookies.find { |cookie| cookie[:name] == "prueba" }
    assert_nil page.evaluate_script("localStorage.getItem('prueba')")
    assert_nil page.evaluate_script("sessionStorage.getItem('prueba')")
  end
end
