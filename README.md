# Libreta de fiado

Una libreta para quien vende fiado: anotas lo que le fías a cada cliente y lo que te paga, y la libreta te dice quién te debe, desde cuándo y cuánto se fió y cobró cada mes.

**Usarla:** https://therenadeus.github.io/libreta-fiado/

- **Anotar** con el teclado: escribe el nombre, Enter, el monto, Enter. Acepta sumas como `800+220`.
- **Quién debe**: deudores de mayor a menor, con los días que llevan sin pagar (atrasado pasados 30 días).
- **Resumen del mes**: fiado y cobrado del mes, comparación con el mes anterior, gráfico día a día y tabla por cliente.
- **Clientes**: agregar, cambiar nombre o borrar.
- **Resumen por cliente** descargable en PDF o Excel, por mes o con todo el historial.
- **Corregir** cualquier anotación (monto, fecha, tipo o cliente) y deshacer.
- **Cuenta**: con correo y contraseña la libreta se guarda en internet y se ve igual en el computador y en el celular. Sin cuenta, funciona igual y guarda solo en el equipo.
- Funciona sin internet: lo anotado se sube solo cuando vuelve la conexión. Si dos equipos anotan a la vez, se juntan las dos libretas sin perder nada.

Es un solo archivo (`index.html`) sin dependencias. También se puede abrir con doble clic desde el computador (en ese caso guarda solo en ese equipo).

## Activar las cuentas (una sola vez)

Las cuentas y la copia en internet usan [Supabase](https://supabase.com) (plan gratis).

1. Crear un proyecto en Supabase.
2. En **SQL Editor**, pegar y ejecutar [`supabase/esquema.sql`](supabase/esquema.sql). Crea la tabla `libretas` con reglas para que cada cuenta solo pueda ver y cambiar su propia libreta.
3. En **Authentication → URL Configuration**, poner como *Site URL* `https://therenadeus.github.io/libreta-fiado/` (es adonde llevan los correos de confirmar cuenta y de cambiar contraseña).
4. Opcional: en **Authentication → Sign In / Providers → Email**, desactivar *Confirm email* si no se quiere confirmar el correo al crear la cuenta.
5. Copiar la *Project URL* y la clave pública (*anon* o *publishable*) en [`config.js`](config.js). Nunca la clave *service_role* / *secret*.

La clave pública está hecha para ir en la página; lo que protege los datos son las reglas del paso 2.

## Cómo se guardan los datos

- En el navegador de cada equipo (`localStorage`), siempre.
- Con cuenta, además en la tabla `libretas` de Supabase: un documento por cuenta.
- Cada cliente y anotación lleva la fecha de su último cambio, y lo borrado deja una marca. Al sincronizar se juntan las dos versiones: gana el cambio más nuevo de cada cosa y lo borrado sigue borrado.
- En **Cuenta y respaldo** se puede bajar una copia en un archivo `.json` y recuperarla después.

Los datos de clientes no están en este repositorio: viven solo en el navegador de cada persona y en su cuenta.
