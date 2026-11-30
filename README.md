# Jornada de Ingeniería 2026 · Universidad Anáhuac Oaxaca

Materiales de la conferencia y el taller que impartí el **26 de noviembre de 2026** a estudiantes de Ingeniería en Tecnologías de la Información y Negocios Digitales.

| | |
|---|---|
| 🎤 **Conferencia** | **“De las bases al impacto: construir sistemas reales en la era de la IA”** · ~60 min · ~61 estudiantes |
| 🛠️ **Taller** | **“Del código a la entrega: automatiza pruebas con GitHub Actions”** · ~135 min · ~20 estudiantes |
| 🌐 **Presentación en línea** | https://idiegoibarra.github.io/jornada-ingenieria-uao-2026/ |
| 📦 **Template del taller** | https://github.com/iDiegoIbarra/campusfest |

---

## Qué pasó

**La conferencia** contó cómo las bases de la carrera (lógica, datos, redes, pruebas) se conectan en sistemas reales, y cómo pasé de escribir código a mano a **diseñar el entorno** en el que trabajan agentes de IA: contexto, reglas, límites y validación. Mensaje central: *“Tus dudas no significan que no seas capaz; muchas veces significan que todavía no ves cómo se conectan las piezas.”*

Cerró con una **demo en vivo**: el público encontró errores en CampusFest, una app ficticia de eventos; ChatGPT propuso un arreglo, y un **pipeline de GitHub Actions** lo validó, compiló y publicó frente al auditorio.

**El taller** fue una competencia: cada estudiante creó su copia de CampusFest, activó GitHub Pages y corrigió 8 bugs visibles, cada uno con una prueba automática. Se permitía usar IA; **el juez era el pipeline**, y un marcador en vivo evaluaba el código publicado de cada participante con pruebas oficiales. Varios llegaron al puntaje máximo, y el pipeline detuvo en producción más de un cambio generado por IA que rompía la app.

## Contenido

| Carpeta | Qué hay |
|---|---|
| [`slides/`](slides/) | Presentación en [Slidev](https://sli.dev): 14 diapositivas con notas del presentador y versión sin internet |
| [`conferencia/`](conferencia/) | PDF, guion por bloques, notas para el celular (`notas-celular.html`), guía de ensayo, guía de la demo y capturas |
| [`taller/`](taller/) | Guía del instructor, bugs, timeline del día y el **marcador** en vivo |
| [`chatgpt/`](chatgpt/) | Prompt usado como copiloto en vivo en la tablet (proyecto de ChatGPT) |
| [`herramientas/`](herramientas/) | Script de Windows que levanta la presentación y la demo con doble clic |

## Reutilizarlo

### La presentación

```powershell
cd slides
npm install
npm run dev        # editar con recarga en vivo: http://localhost:3030
npm run build      # compilar
npm run offline    # presentar sin internet: http://localhost:4000 (presentador: /presenter)
```

### El taller

1. Cada participante usa el template **https://github.com/iDiegoIbarra/campusfest** (botón *Use this template*). No hace falta instalar nada: se edita en github.dev.
2. Sigue [`taller/GUIA-INSTRUCTOR.md`](taller/GUIA-INSTRUCTOR.md): guion de 130 minutos, planes B y problemas comunes.
3. Para el marcador, crea un Issue donde los participantes comenten su usuario:

   ```powershell
   $env:GITHUB_TOKEN = (gh auth token)
   $env:MARCADOR_ISSUE = "tu-usuario/tu-template#1"
   node taller/marcador/server.mjs      # http://localhost:8080
   ```

   El marcador soporta repos con mayúsculas o nombres distintos, comentarios con el nombre en vez del usuario, y lectura desde `main` si Pages falla (`--fuente=raw`).

### Notas para el celular

Abre `conferencia/notas-celular.html` en Chrome y agrégala a la pantalla de inicio. Funciona sin internet y muestra, en cada tarjeta, la frase de arranque, las ideas, la frase puente y lo que sigue, además del ritmo contra el reloj. Para editar el contenido, modifica `DECKS` en el mismo archivo.

## Lecciones

- **Un pipeline es el mejor juez cuando se permite IA**: evalúa lo publicado, no lo que se dice.
- **Ten un repo de demo aparte del template**: nunca hagas la demo sobre el repositorio que van a copiar los participantes.
- **Los nombres de repos varían** (`Campusfest`, `campuesfest-`): resuélvelos con la API en lugar de suponerlos.
- **`actions/deploy-pages@v5` puede fallar de forma intermitente** ([actions/deploy-pages#451](https://github.com/actions/deploy-pages/issues/451)): separa empaquetar y publicar y agrega un reintento.

## Licencia

Código bajo **MIT** ([`LICENSE`](LICENSE)). Diapositivas y documentos bajo **CC BY 4.0** ([`LICENSE-CONTENT.md`](LICENSE-CONTENT.md)). Fuente Outfit bajo SIL OFL 1.1.

CampusFest y todos sus eventos, lugares y personas son ficticios.
