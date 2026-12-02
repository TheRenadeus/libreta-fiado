// Datos del proyecto de Supabase que guarda las libretas en internet.
// Se sacan de Supabase → Project Settings → API (o "Connect"):
//   supabaseUrl: la "Project URL", por ejemplo https://abcdefghijkl.supabase.co
//   supabaseKey: la clave pública "anon" o "publishable" (NO la "service_role" ni la "secret").
// La clave pública está hecha para ir en la página: lo que protege los datos son las reglas
// de supabase/esquema.sql (cada cuenta solo puede leer y cambiar su propia libreta).
// Si se dejan vacías, la libreta funciona igual pero guarda solo en el equipo.
window.LIBRETA_CONFIG = {
  supabaseUrl: 'https://omwxzhxoornberxbamko.supabase.co',
  supabaseKey: 'sb_publishable_G3xvE7nTQ2NVABxg7fM7kA_-1eVkiwH'
};
