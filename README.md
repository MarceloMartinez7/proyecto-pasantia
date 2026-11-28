# Agenda de contactos

Aplicación web de pasantía desarrollada con Ruby on Rails y PostgreSQL. Permite guardar contactos, buscarlos por nombre o correo, editar sus datos y confirmar su eliminación. El nombre y el correo son obligatorios y el modelo valida el formato del correo.

## Ejecutar en Windows

El proyecto usa Ruby 3.4.13 y Rails 8.1.4.1. Para desarrollo se utilizó PostgreSQL 18. Necesitás Git, Bundler y el servicio de PostgreSQL en ejecución.

Desde PowerShell, descargá el proyecto e instalá las dependencias.

```powershell
git clone https://github.com/MarceloMartinez7/proyecto-pasantia.git
cd proyecto-pasantia
bundle install
```

Configurá la conexión en la misma ventana. El ejemplo usa el usuario local `postgres`. Si usás otro usuario, debe tener permiso para crear las bases de desarrollo y pruebas. La contraseña se ingresa de forma oculta y las variables duran hasta que cierres la sesión.

```powershell
$env:PGHOST = '127.0.0.1'
$env:PGPORT = '5432'
$env:PGUSER = 'postgres'
$clave = Read-Host 'Contraseña de PostgreSQL' -AsSecureString
$env:PGPASSWORD = [System.Net.NetworkCredential]::new('', $clave).Password
```

En la primera ejecución, creá las bases y aplicá las migraciones. Si un comando falla, revisá su salida antes de continuar.

```powershell
ruby bin/rails db:create
ruby bin/rails db:migrate
```

Arrancá el servidor y mantené abierta la terminal mientras usás la aplicación.

```powershell
ruby bin/rails server -b 127.0.0.1 -p 3000
```

Cuando aparezca `Listening`, abrí [la agenda local](http://127.0.0.1:3000/). Para detener el servidor, presioná Ctrl+C. En sesiones posteriores, entrá a la carpeta, configurá las variables de conexión y arrancá el servidor.

## Pruebas

Desde el directorio del proyecto, con las variables de conexión configuradas, ejecutá la suite en la base de pruebas.

```powershell
ruby bin/rails test
```

Las pruebas del modelo comprueban el guardado y las validaciones. Las pruebas de integración recorren el CRUD, la confirmación de eliminación, la presentación de errores y la búsqueda.

Para comprobar el recorrido desde el navegador, ejecutá las pruebas de sistema. Necesitás Google Chrome instalado; Selenium lo ejecuta sin abrir una ventana.

```powershell
ruby bin/rails test:system
```

## Recorrido para la demostración

1. Abrí **Nuevo contacto**, ingresá un nombre y un correo, y guardá. El contacto aparece en el listado.
2. Buscá una parte del nombre o del correo. Elegí **Limpiar búsqueda** para recuperar el listado completo.
3. Elegí **Editar**, cambiá el nombre y guardá. Comprobá el cambio en el listado.
4. Elegí **Eliminar** y luego **Cancelar**. Verificá que el contacto siga ahí. Repetí la operación y elegí **Sí, eliminar** para confirmar.

## Organización MVC

| Ubicación | Responsabilidad |
| --- | --- |
| `app/models/contact.rb` | Valida los datos y define la búsqueda en PostgreSQL. |
| `app/controllers/contacts_controller.rb` | Recibe las solicitudes, coordina el modelo y decide qué vista mostrar o a dónde redirigir. |
| `app/views/contacts/` | Presenta el listado, el formulario compartido y la confirmación de eliminación. |
| `config/routes.rb` | Conecta la página de inicio y las operaciones de contactos con el controlador. |
