require "test_helper"

class ContactTest < ActiveSupport::TestCase
  setup do
    @contact = Contact.new(name: "Ana Pérez", email: "ana@example.com")
  end

  test "guarda un contacto con nombre y correo válidos" do
    @contact.save!
    assert_equal "ana@example.com", @contact.reload.email
  end

  test "requiere un nombre" do
    @contact.name = " "
    assert_not @contact.valid?
    assert @contact.errors.of_kind?(:name, :blank)
  end

  test "requiere un correo" do
    @contact.email = ""
    assert_not @contact.valid?
    assert @contact.errors.of_kind?(:email, :blank)
  end

  test "rechaza un correo con formato inválido" do
    @contact.email = "correo sin arroba"
    assert_not @contact.valid?
    assert @contact.errors.of_kind?(:email, :invalid)
  end
end
