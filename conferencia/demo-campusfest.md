# Demo CampusFest · 15:05–15:20 (15 min)

**Idea:** el público encuentra errores → definimos la regla → ChatGPT propone el código → **el pipeline decide** → se publica.

- Repo de la demo: **https://github.com/iDiegoIbarra/campusfest-demo** (copia del template; NO uses `iDiegoIbarra/campusfest`, que es el de los alumnos).
- Sitio publicado: **https://idiegoibarra.github.io/campusfest-demo/?hoy=2026-11-26**
- Bug que se corrige: **BUG-4, “$0” → “Gratis”**. No uses el BUG-0 (es el guiado del taller).
- Tu copia local no se toca: ya **no** hace falta `git checkout` antes del taller.

---

## Preparación (14:10)

Pestañas del navegador, en este orden:
1. CampusFest local (lo abre el script del escritorio): `http://localhost:5173/?hoy=2026-11-26`
2. Repo de la demo: `https://github.com/iDiegoIbarra/campusfest-demo`
3. Sitio publicado de la demo (el de arriba)
4. ChatGPT en un chat **nuevo** (zoom 150 %: `Ctrl` `+`)

**Nunca proyectes la app de Copilot:** muestra sesiones del trabajo.

---

## Paso a paso

### 15:05 · Observar (3 min) — pestaña 1
“Esta es CampusFest, una app ficticia de eventos. ¿Qué ven raro?” Espera 2–3 respuestas.
Pista si nadie habla: “miren el precio de la Posada de proyectos”.

### 15:08 · Regla (1 min)
“Vamos con uno: los eventos gratis dicen $0. Regla: 0 → ‘Gratis’; cualquier otro precio sigue igual ($50). No cambiar nada más.”

### 15:09 · Rama y prueba (2 min) — pestaña 2
1. Tecla **`.`** → se abre github.dev. “Es el mismo editor que usarán en el taller.”
2. Abajo a la izquierda: **main → Create new branch → `fix/gratis`**.
3. `tests/bugs.test.js` → prueba `[BUG-4]` → cambia `test.skip(` por `test(`.
   “Activé la prueba: así sabremos si el cambio sirve.”

### 15:11 · Prompt en vivo (2 min) — pestaña 4
1. En github.dev abre `src/js/logic.js`, copia la función `formatPrice`.
2. En ChatGPT escribe (corto, frente a ellos) y pega la función:
   > Esta función muestra "$0" cuando el precio es 0. Cámbiala para que 0 regrese "Gratis" y los demás precios sigan como "$50". No cambies el nombre ni nada más.
3. Lee la respuesta en voz alta: “¿cumple la regla?”

Respuesta esperada (si ChatGPT falla, escríbela tú):
```js
export function formatPrice(price) {
  return price === 0 ? 'Gratis' : `$${price}`;
}
```

### 15:13 · Commit y PR (2 min)
1. Pega la función en github.dev. **Source Control** (`Ctrl+Shift+G`) → mensaje `Gratis en lugar de $0` → **Commit & Push**.
2. Ve a la pestaña 2 y recarga → **Compare & pull request** → **Create pull request**.
3. Se ven los checks **1 · Validar** y **2 · Compilar** corriendo (~30 s). Entra a **Details** de Validar → resumen: **BUG-4 ✅**.
   “Si la IA se hubiera equivocado, esto estaría en rojo y no podría publicarse.”

### 15:15 · Merge y pipeline (2 min)
1. **Merge pull request → Confirm merge**.
2. Pestaña **Actions** → **4 · CI/CD** → muestra el grafo: Validar → Compilar → Empaquetar → Publicar (~1 min).
   Mientras corre: “Valida, compila, empaqueta y publica. Si un paso falla, no llega a producción.”

### 15:17 · Resultado (1 min) — pestaña 3
Recarga con **`Ctrl+F5`**:
- Posada de proyectos → **Gratis** ✅
- Batalla de minisumo → **$50** ✅
- Pie de página: **el commit cambió** → “llegó por el pipeline”.

### 15:18 · Puente al taller (2 min)
“Eso es lo que harán en el taller a las 15:45 en el Aula C24: quedan 7 errores, se vale la IA, el juez es el pipeline.”

---

## Plan B

| Si pasa | Haz esto |
|---|---|
| ChatGPT tarda o no hay internet | Escribe tú la respuesta esperada |
| Checks lentos | Explica el YAML de `.github/workflows/1-validar.yml` mientras esperan |
| Publicar falla (“No artifacts named github-pages”) | “Esto me pasó ayer” → Actions → 4 · CI/CD → **Run workflow** |
| Vas tarde | Salta el commit de prueba en rojo; haz merge directo |
| Sin internet | Capturas `capturas-demo/1-antes-precio-0.png` y `2-despues-gratis.png` |

## Para repetir el ensayo

Después de ensayar, regresa el repo de demo al estado con bug: en GitHub abre el PR fusionado → **Revert** → crea el PR de revert → **Merge**. CI/CD vuelve a publicar el sitio con “$0”.
