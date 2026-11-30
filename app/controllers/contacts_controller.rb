class ContactsController < ApplicationController
  before_action :set_contact, only: %i[edit update confirm_destroy destroy]
  around_action :use_spanish

  def index
    @query = params.permit(:q)[:q].to_s.strip
    # El id mantiene un orden estable cuando varios contactos tienen el mismo nombre.
    @contacts = Contact.search(@query).order(:name, :id).to_a
  end

  def new
    @contact = Contact.new
  end

  def create
    @contact = Contact.new(contact_params)
    if @contact.save
      redirect_to root_path, notice: "Contacto creado."
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    if @contact.update(contact_params)
      redirect_to root_path, notice: "Cambios guardados.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # Esta petición solo muestra la confirmación; destroy realiza la eliminación.
  def confirm_destroy
  end

  def destroy
    @contact.destroy!
    redirect_to root_path, notice: "Contacto eliminado.", status: :see_other
  end

  private

  # Las acciones sobre un contacto inexistente responden con 404 mediante find.
  def set_contact
    @contact = Contact.find(params[:id])
  end

  def contact_params
    params.expect(contact: [ :name, :email ])
  end

  # Limita el idioma a esta petición y restaura el anterior al terminar.
  def use_spanish(&action)
    I18n.with_locale(:es, &action)
  end
end
