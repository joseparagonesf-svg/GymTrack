# GymTrack

App para apuntar los pesos del gimnasio. Creas rutinas (ejercicios + número de series), pulsas «Empezar» en el gym y solo rellenas kilos y repeticiones; puedes añadir ejercicios y series sobre la marcha, hay cronómetro y avisa de récords. Al terminar ves un resumen comparado con la última vez que hiciste esa rutina. «Perfil» tiene un calendario con los días entrenados y tu racha de semanas. «Registro» guarda cada entreno con fecha, duración y series; «Progreso» muestra la gráfica de cada ejercicio. Sin cobertura sigue funcionando: guarda los cambios en el dispositivo y los sube cuando vuelve la conexión. Funciona en el móvil y en el ordenador; los datos se guardan en Supabase y se ven en los dos.

## Archivos
- `index.html`: la app.
- `config.js`: dirección y clave pública de tu proyecto Supabase.
- `setup.sql`: crea las tablas en Supabase (cada usuario solo ve sus datos).
- `amigos.sql`: añade los amigos.
- `notas.sql`: añade las notas por ejercicio (privadas). Sin él, la app funciona igual pero no las muestra.
- `sw.js`: guarda una copia de la app para abrirla sin conexión.
- `manifest.json`, `icon.*`: para instalarla en la pantalla de inicio del móvil.

## Puesta en marcha (una vez)
1. Crea un proyecto gratis en https://supabase.com.
2. En Supabase > SQL Editor, pega `setup.sql` y pulsa Run. Haz lo mismo con `amigos.sql` y `notas.sql`.
3. En Project Settings > API copia la "Project URL" y la clave "anon" / "publishable" en `config.js`.
4. Publica la carpeta en GitHub Pages y abre la dirección en el móvil y el ordenador.
5. En el móvil: menú del navegador > "Añadir a pantalla de inicio".

Si `config.js` está vacío, la app funciona igual pero guarda los datos solo en ese navegador.
