require "application_system_test_case"

class ContactsSystemTest < ApplicationSystemTestCase
  test "permite cancelar la eliminación antes de confirmar la baja" do
    visit root_path
    click_link "Nuevo contacto"
    fill_in "Nombre", with: "Contacto de prueba"
    fill_in "Correo electrónico", with: "prueba@example.com"
    click_button "Guardar contacto"

    within("li", text: "prueba@example.com") { click_link "Eliminar" }
    assert_text "prueba@example.com"
    click_link "Cancelar"

    within("li", text: "prueba@example.com") { click_link "Eliminar" }
    click_button "Sí, eliminar"
    assert_text "Contacto eliminado."
    assert_no_text "prueba@example.com"
  end
end
