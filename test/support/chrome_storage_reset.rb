# Chrome 158 rechaza el origen "*" usado por Capybara 3.40 al limpiar la sesión.
# Retirar cuando Capybara resuelva https://github.com/teamcapybara/capybara/issues/2865.
# Las pruebas de esta aplicación visitan un solo origen: el servidor de Capybara.
module ChromeStorageReset
  private

  def execute_cdp(command, params = {})
    return super unless command == "Storage.clearDataForOrigin" && params[:origin] == "*"

    types = params.fetch(:storageTypes).split(",")
    super("Network.clearBrowserCookies") if types.delete("cookies")

    if types.any?
      origin = Capybara.current_session.server.base_url
      super(command, params.merge(origin: origin, storageTypes: types.join(",")))
    end
  end
end

Capybara::Selenium::Driver::ChromeDriver.prepend(ChromeStorageReset)
