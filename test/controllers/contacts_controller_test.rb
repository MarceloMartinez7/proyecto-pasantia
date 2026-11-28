require "test_helper"

class ContactsControllerTest < ActionDispatch::IntegrationTest
  test "busca por nombre o correo y permite volver al listado" do
    Contact.create!(name: "Ana López", email: "ventas_norte@example.com")
    Contact.create!(name: "Luis", email: "ventas-sur@example.com")

    [ "  LÓPEZ ", "VENTAS_" ].each do |query|
      get root_path, params: { q: query }
      assert_response :success
      assert_select ".contacts li", count: 1
      assert_select ".contacts strong", text: "Ana López"
    end

    get root_path, params: { q: "%" }
    assert_select "h2", text: "Sin resultados"
    assert_select "a[href=?]", root_path, text: "Limpiar búsqueda"

    get root_path
    assert_select ".contacts li", count: 2
  end

  test "gestiona un contacto desde la agenda" do
    get root_path
    assert_response :success
    assert_select "a[href=?]", new_contact_path

    get new_contact_path
    assert_select "form[action=?]", contacts_path
    assert_difference("Contact.count", 1) do
      post contacts_path, params: { contact: { name: "Ana", email: "ana@example.com" } }
    end
    follow_redirect!
    assert_select "strong", text: "Ana"
    contact = Contact.find_by!(email: "ana@example.com")

    get edit_contact_path(contact)
    assert_select "input[value=?]", "Ana"
    patch contact_path(contact), params: { contact: { name: "Ana Pérez", email: contact.email } }
    assert_redirected_to root_path
    assert_equal "Ana Pérez", contact.reload.name

    assert_no_difference("Contact.count") { get confirm_destroy_contact_path(contact) }
    assert_select "a[href=?]", root_path, text: "Cancelar"
    assert_select "form[action=?]", contact_path(contact)
    assert_difference("Contact.count", -1) { delete contact_path(contact) }
    assert_redirected_to root_path
  end

  test "muestra los errores sin perder los datos ingresados" do
    assert_no_difference("Contact.count") do
      post contacts_path, params: { contact: { name: "Ana", email: "incorrecto" } }
    end
    assert_response :unprocessable_content
    assert_select "[role=alert] li", text: "El correo tiene un formato inválido."
    assert_select "input[value=?]", "Ana"
  end
end
