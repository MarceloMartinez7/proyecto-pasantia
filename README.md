# Agenda de contactos

Aplicación web desarrollada con Ruby on Rails y PostgreSQL como proyecto de pasantía. Permite registrar contactos con nombre y correo electrónico, buscarlos, editar sus datos y confirmar su eliminación.

## Funcionalidades

- Listado de contactos ordenado por nombre.
- Búsqueda por una parte del nombre o del correo, sin distinguir mayúsculas y minúsculas.
- Creación y edición con validación de campos obligatorios y del formato del correo.
- Pantalla de confirmación antes de eliminar un contacto.

La interfaz y los mensajes de validación están en español. Si un formulario contiene errores, conserva los datos ingresados para corregirlos.

## Requisitos

El entorno de desarrollo utiliza Ruby **3.4.13**, Rails **8.1.4.1**, Bundler **2.6.9** y PostgreSQL **18**. Las versiones de las dependencias están registradas en `Gemfile.lock`.

Para seguir las instrucciones en Windows se necesita Git, RubyInstaller con Devkit y PostgreSQL instalado con el servicio en ejecución. Devkit permite compilar las gemas que tienen extensiones nativas. Para las pruebas de sistema también se necesita Google Chrome.

## Instalación y ejecución en Windows

Desde PowerShell, clona el repositorio e instala las dependencias:

```powershell
git clone https://github.com/MarceloMartinez7/proyecto-pasantia.git
cd proyecto-pasantia
bundle install
```

Configura la conexión a PostgreSQL en la misma terminal. El ejemplo usa el usuario local `postgres`; si utilizas otro, debe tener permiso para crear las bases de desarrollo y pruebas.

```powershell
$env:PGHOST = '127.0.0.1'
$env:PGPORT = '5432'
$env:PGUSER = 'postgres'
$clave = Read-Host 'Contraseña de PostgreSQL' -AsSecureString
$env:PGPASSWORD = [System.Net.NetworkCredential]::new('', $clave).Password
```

La contraseña se ingresa de forma oculta. Las variables se mantienen en esa sesión de PowerShell y no se guardan en el repositorio.

La búsqueda sigue las reglas de comparación de PostgreSQL. Para buscar nombres con tildes sin distinguir mayúsculas, utiliza una configuración regional que contemple esas letras, como `es-NI` con ICU. La configuración regional `C` no realiza esa comparación para letras acentuadas.

En la primera ejecución, crea las bases de datos y aplica las migraciones. Si un comando falla, revisa su salida antes de continuar.

```powershell
ruby bin/rails db:create
ruby bin/rails db:migrate
```

Inicia el servidor y mantén abierta la terminal mientras utilizas la aplicación:

```powershell
ruby bin/rails server -b 127.0.0.1 -p 3000
```

Cuando aparezca `Listening`, abre [la agenda local](http://127.0.0.1:3000/). Para detener el servidor, presiona Ctrl+C. En sesiones posteriores, entra a la carpeta del proyecto, configura las variables de conexión e inicia el servidor.

## Pruebas y comprobaciones

Ejecuta estos comandos desde el directorio del proyecto, con PostgreSQL en ejecución y las variables de conexión configuradas:

```powershell
ruby bin/rails test
ruby bin/rails test:system
```

Las pruebas del modelo cubren el guardado y las validaciones. Las pruebas de integración comprueban la gestión de contactos, la búsqueda, la confirmación de eliminación y los errores del formulario. Las pruebas de sistema recorren la aplicación con Selenium y Chrome sin abrir una ventana visible.

Para comprobar el estilo de Ruby, analizar el código y las dependencias, y verificar la carga de clases:

```powershell
ruby bin/rubocop
ruby bin/brakeman --no-pager
ruby bin/bundler-audit check --update
ruby bin/rails zeitwerk:check
```

Las auditorías pueden necesitar conexión a Internet para consultar sus actualizaciones. El flujo de GitHub Actions definido en `.github/workflows/ci.yml` ejecuta comprobaciones de estilo, seguridad y pruebas con PostgreSQL.

## Organización del código

El proyecto sigue la estructura MVC de Rails:

| Ubicación | Responsabilidad |
| --- | --- |
| `app/models/contact.rb` | Valida los datos y define la búsqueda en PostgreSQL. |
| `app/controllers/contacts_controller.rb` | Coordina el listado, los formularios y las operaciones sobre los contactos. |
| `app/views/contacts/` | Presenta el listado, el formulario compartido y la confirmación de eliminación. |
| `config/routes.rb` | Define la página de inicio y las rutas de contactos. |
| `test/` | Contiene las pruebas del modelo, de integración y de sistema. |

## Recorrido de demostración

1. Selecciona **Nuevo contacto**, ingresa un nombre y un correo y guarda. Comprueba que el contacto aparece en el listado.
2. Busca una parte del nombre o del correo. Selecciona **Limpiar búsqueda** para recuperar el listado completo.
3. Selecciona **Editar**, cambia el nombre y guarda. Comprueba el cambio en el listado.
4. Selecciona **Eliminar** y luego **Cancelar**. Comprueba que el contacto sigue en la agenda. Repite la operación y selecciona **Sí, eliminar** para confirmar.

## Alcance

La entrega está orientada a la evaluación académica y a su ejecución local. La agenda no incluye autenticación ni separación de contactos por usuario. Permite registrar varios contactos con el mismo correo y muestra el listado sin paginación.
