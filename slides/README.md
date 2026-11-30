# Conferencia · “De las bases al impacto: construir sistemas reales en la era de la IA”

Presentación v7 en [Slidev](https://sli.dev). Jornada de Ingeniería 2026 · Universidad Anáhuac Oaxaca · jueves 26 de noviembre, 14:30.

## Usar el día de la conferencia (sin internet)

```powershell
cd slides
npm install           # solo la primera vez
npm run build
npm run offline
```

- Diapositivas: http://localhost:4000 → `F` para pantalla completa.
- Modo presentador (actual + siguiente + notas + cronómetro): http://localhost:4000/presenter
  - Con **pantalla extendida**: presentador en la laptop y diapositivas en el proyector.
  - Con **pantalla duplicada**: usa solo las diapositivas y las notas del celular.
- Avanzar: flecha derecha, espacio o el reloj (Samsung PPT Controller / Clicker). Cada clic revela la siguiente idea.

## Editar

```powershell
npm run dev        # http://localhost:3030 con recarga en vivo
npm run build      # vuelve a generar dist/ para npm run offline
```

| Archivo | Para qué |
|---|---|
| `slides.md` | Las 14 diapositivas y sus notas (comentarios `<!-- -->` al final de cada una) |
| `style.css` | Mundo visual: línea de metro, colores de línea, Outfit |
| `slide-top.vue` | Línea de estaciones abajo, que marca la sección actual |
| `components/Picto.vue` | Pictogramas tipo metro |
| `public/img/` | Captura de CampusFest, captura real del error de GitHub Actions y QR de LinkedIn |
| `previews/` | Los 3 estilos de prueba (A, B y C) |

## Diapositivas

1. Portada · 2. Lo que imaginaba · 3. Las piezas se juntan · 4. Entenderlo en la práctica (CampusFest) · 5. Lo que me costaba · 6. El error de ayer · **7. GIRO** · 8. Diseñar el entorno · 9. Cómo controlo la IA · 10. Cierre · 11–13. Demo · 14. Preguntas + QR

Guion completo, notas del celular y demo: carpeta `../conferencia/`.
