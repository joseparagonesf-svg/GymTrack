# GymTrack

App para apuntar los pesos del gimnasio. Creas rutinas (ejercicios + número de series), pulsas «Empezar» en el gym y solo rellenas kilos y repeticiones; puedes añadir ejercicios y series sobre la marcha, hay cronómetro y avisa de récords. «Registro» guarda cada entreno con fecha, duración y series; «Progreso» muestra la gráfica de cada ejercicio. Funciona en el móvil y en el ordenador; los datos se guardan en Supabase y se ven en los dos.

## Archivos
- `index.html`: la app.
- `config.js`: dirección y clave pública de tu proyecto Supabase.
- `setup.sql`: crea las tablas en Supabase (cada usuario solo ve sus datos).
- `manifest.json`, `icon.*`: para instalarla en la pantalla de inicio del móvil.

## Puesta en marcha (una vez)
1. Crea un proyecto gratis en https://supabase.com.
2. En Supabase > SQL Editor, pega `setup.sql` y pulsa Run.
3. En Project Settings > API copia la "Project URL" y la clave "anon" / "publishable" en `config.js`.
4. Publica la carpeta en GitHub Pages y abre la dirección en el móvil y el ordenador.
5. En el móvil: menú del navegador > "Añadir a pantalla de inicio".

Si `config.js` está vacío, la app funciona igual pero guarda los datos solo en ese navegador.
