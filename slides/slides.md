---
theme: default
title: De las bases al impacto
info: Conferencia · Jornada de Ingeniería 2026 · Universidad Anáhuac Oaxaca
colorSchema: light
fonts:
  provider: none
transition: fade
class: is-dark
drawings:
  enabled: false
---

<div class="h-full flex flex-col justify-center">
  <div class="cover-line">
    <i /><i /><i class="on" />
  </div>
  <h1 class="cover-title">De las bases<br>al impacto</h1>
  <p class="cover-sub">Construir sistemas reales en la era de la IA</p>
  <p class="cover-who">Diego Ibarra · Ingeniero de software · Jornada de Ingeniería UAO 2026</p>
</div>

<style>
.cover-line { position: relative; display: flex; gap: 7rem; margin-bottom: 2.2rem; }
.cover-line::before { content: ""; position: absolute; left: 0; right: -3.4rem; top: 50%; height: 10px; margin-top: -5px; border-radius: 5px; background: linear-gradient(90deg, var(--l-pink) 0 33%, var(--l-orange) 33% 66%, var(--l-blue) 66%); }
.cover-line i { position: relative; width: 34px; height: 34px; border-radius: 50%; background: var(--ink); border: 7px solid #fff; }
.cover-line i.on { border-color: var(--l-sky); transform: scale(1.3); }
.cover-title { font-size: 4.6rem !important; line-height: 0.98 !important; letter-spacing: -0.035em !important; margin: 0 0 1rem !important; }
.cover-sub { font-size: 1.7rem !important; color: var(--on-dark-soft); margin: 0; }
.cover-who { font-size: 1.05rem !important; color: #9a9ba3; margin-top: 2.4rem; }
</style>

<!--
ARRANQUE: "Buenas tardes. Gracias por invitarme. Yo también estudié Ingeniería en Computación aquí en Oaxaca, en la Mixteca."
- Pregunta a mano alzada: ¿quién entró imaginando que pronto iba a crear cosas con programación?
- "Yo también. Y lo que veía en las materias no se parecía a esa imagen."
PUENTE: "Les cuento cómo fui conectando esas dos cosas."
-->

---

# Lo que imaginaba y lo que encontré

<div class="pieces">
  <div class="piece" style="--r:-6deg"><Picto name="terminal" color="var(--l-pink)" :size="72" /><span>Comandos</span></div>
  <div class="piece" style="--r:4deg; margin-top:3rem"><Picto name="red" color="var(--l-orange)" :size="72" /><span>Redes</span></div>
  <div class="piece" style="--r:-3deg; margin-top:1rem"><Picto name="datos" color="var(--l-blue)" :size="72" /><span>Bases de datos</span></div>
  <div class="piece" style="--r:7deg; margin-top:4rem"><Picto name="app" color="var(--l-purple)" :size="72" /><span>Sintaxis</span></div>
</div>

<p v-click class="big-quote mt-14">“No veía cómo se conectaban las piezas.”</p>

<style>
.pieces { display: flex; justify-content: space-between; padding: 0 2rem; margin-top: 1.5rem; }
.piece { display: grid; justify-items: center; gap: 0.7rem; transform: rotate(var(--r)); }
.piece span { font-size: 1.2rem; font-weight: 600; }
</style>

<!--
ARRANQUE: "Cuando entré a la universidad quería hacer cosas dinámicas con programación."
- Encontré comandos, redes, bases de datos, sintaxis… tecnicismos.
- No veía qué estaba construyendo. [clic] "No veía cómo se conectaban las piezas."
- Aisladas no parecen nada; las apps reales están hechas de esas piezas.
- Pregunta sin pedir respuesta: ¿les ha pasado aprender algo y no imaginar dónde usarlo?
PUENTE: "A mí me ayudó empezar a juntar piezas en proyectos."
-->

---

# Cuando las piezas empezaron a juntarse

<div class="joined">
  <div class="route" style="grid-template-columns: repeat(4, 1fr); --line: linear-gradient(90deg, var(--l-pink), var(--l-orange), var(--l-blue), var(--l-purple))">
    <div class="stop" style="--c: var(--l-pink)"><i /><b>Lógica</b></div>
    <div class="stop" style="--c: var(--l-orange)"><i /><b>Datos</b></div>
    <div class="stop" style="--c: var(--l-blue)"><i /><b>Interacción</b></div>
    <div class="stop" style="--c: var(--l-purple)"><i /><b>Algo que otra persona usa</b></div>
  </div>
  <div class="flex gap-5 mt-5">
    <div class="panel !py-3 flex items-center gap-4"><Picto name="juego" color="var(--l-pink)" :size="44" /><span class="text-lg font-600">Videojuegos</span></div>
    <div class="panel !py-3 flex items-center gap-4"><Picto name="caja" color="var(--l-orange)" :size="44" /><span class="text-lg font-600">Puntos de venta</span></div>
  </div>
</div>

<div v-click class="grid grid-cols-2 gap-5 mt-5">
  <div class="panel !py-3">
    <h2>2021 · QA en Sikanda</h2>
    <p class="soft !text-base !mt-1 !mb-0">App con juegos para enseñar español, zapoteco y mixteco a niñas y niños de Oaxaca. Casos de prueba, pruebas y reporte de defectos.</p>
  </div>
  <div class="panel !py-3">
    <h2>Google Solution Challenge 2021</h2>
    <p class="soft !text-base !mt-1 !mb-0">Reconocimiento <strong>Top 50 Semi-finalist</strong> en mi perfil de Google Developers.</p>
  </div>
</div>

<!--
ARRANQUE: "En semestres más avanzados empecé a integrar lo que ya había visto."
- Videojuegos y puntos de venta: lógica + datos + interacción.
- No entendí todo de golpe: fue un primer vistazo.
- [clic] 2021: QA en Sikanda → pensar en quien usa el producto.
- Aparte: Google Solution Challenge 2021, Top 50 Semi-finalist. NO decir que fue con Sikanda.
- Empezando = juntando piezas · avanzados = combinándolas.
PUENTE: "La conexión completa me llegó después, ya trabajando."
-->

---

# Entenderlo en la práctica

<div class="grid grid-cols-[1.15fr_1fr] gap-10 items-start">
  <img class="shot" src="/img/campusfest.png" alt="CampusFest, app ficticia de eventos">
  <div>
    <p class="!mt-0"><strong>Petición:</strong> “muestra cuántos lugares quedan”.</p>
    <v-clicks>
      <p class="soft">¿Y si se inscriben más de los que caben?</p>
      <p class="soft">¿Qué dice si queda <strong>uno</strong>?</p>
      <p class="soft">¿Y si el evento <strong>ya pasó</strong>?</p>
      <p class="soft">¿Y si es <strong>gratis</strong>?</p>
      <div class="flow"><span>Pregunta</span><i>→</i><span>Regla</span><i>→</i><span>Prueba</span></div>
    </v-clicks>
  </div>
</div>

<style>
.flow { display: flex; align-items: center; gap: 0.6rem; margin-top: 1.2rem; }
.flow span { background: var(--ink); color: #fff; font-weight: 700; font-size: 1.2rem; padding: 0.4rem 0.9rem; border-radius: 999px; }
.flow i { font-style: normal; font-size: 1.4rem; color: var(--ink-soft); }
</style>

<!--
ARRANQUE: "Al iniciar mi vida profesional entendí cómo se conectaban esas bases. Se los explico con una app inventada: CampusFest."
- En el trabajo casi nunca empiezas en blanco: sistemas que ya existen, equipo, revisión.
- Petición: "muestra cuántos lugares quedan". [clics] ¿de más? ¿queda 1? ¿ya pasó? ¿gratis?
- Pregunta → regla → prueba.
- Pregunta al público (1 min): "¿qué caso probarían ustedes?" · escucha 2.
- Los fundamentos no son trámite.
PUENTE: "Entender el sistema no hizo que desaparecieran mis dudas."
-->

---

# Lo que me costaba

<div class="grid grid-cols-3 gap-6">
  <div class="panel flex items-center gap-4"><Picto name="persona" color="var(--l-purple)" /><span class="text-xl font-600">Sentirme capaz</span></div>
  <div class="panel flex items-center gap-4"><Picto name="red" color="var(--l-purple)" /><span class="text-xl font-600">Compatibilidades</span></div>
  <div class="panel flex items-center gap-4"><Picto name="contexto" color="var(--l-purple)" /><span class="text-xl font-600">Documentación larga</span></div>
</div>

<h2 v-click class="!mt-12 !mb-6">Lo que me ayudó: hacer el problema más pequeño</h2>

<div v-after class="route" style="grid-template-columns: repeat(4, 1fr); --line: var(--l-purple)">
  <div class="stop" style="--c: var(--l-purple)"><i /><b>¿Qué esperaba?</b></div>
  <div class="stop" style="--c: var(--l-purple)"><i /><b>¿Qué pasó?</b></div>
  <div class="stop" style="--c: var(--l-purple)"><i /><b>¿Qué cambió?</b></div>
  <div class="stop" style="--c: var(--l-purple)"><i /><b>¿Cómo lo compruebo?</b></div>
</div>

<!--
ARRANQUE: "Una de las cosas más difíciles para mí fue sentirme capaz."
- Proponer ideas · compatibilidades · documentación larga.
- [clic] Problema más pequeño · probar · pedir ayuda · sí, arruiné builds y deploys.
- Pedir ayuda no es dejarle el problema a otro: cuentas qué intentaste, qué viste y qué te falta.
PUENTE: "Les cuento algo que me pasó ayer."
-->

---

# El error de ayer

<div class="grid grid-cols-[1.25fr_1fr] gap-10 items-start">
  <div>
    <img class="shot" src="/img/error-pages.png" alt="Run de GitHub Actions: Validar y Compilar en verde, Publicar en rojo">
    <p v-click="6" class="big-quote !mt-6 !mb-0">El error es información.</p>
  </div>
  <div>
    <v-clicks>
      <p class="!mt-0"><strong>Esperaba:</strong> publicar el sitio del taller.</p>
      <p><strong>Pasó:</strong> “no se encontró el paquete del sitio”.</p>
      <p><strong>Pensé:</strong> “configuré algo mal”.</p>
      <p><strong>Hice:</strong> leí el log con un agente de IA → era un <strong>bug de GitHub</strong>, reportado ese mismo día.</p>
      <p><strong>Cambié:</strong> separé el paso en dos + reintento automático → <span class="text-[var(--l-green)] font-700">verde</span>.</p>
    </v-clicks>
  </div>
</div>

<!--
Anécdota real (90 s), del 25 de noviembre.
- Esperaba: preparando el taller de hoy, publiqué el sitio de práctica.
- Pasó: el paso de publicar falló: "no se encontró el paquete del sitio".
- Pensé: "configuré algo mal". Revisé permisos y documentación.
- Hice: leí el log con calma, con un agente de IA; encontramos un reporte abierto: bug de GitHub. Volver a ejecutar todo lo empeoraba.
- Cambié: separé el paso en dos y agregué un reintento automático. Verde.
- Aprendí: el error es información; me dice qué suposición revisar, aunque a veces no sea mía.
PUENTE: "Y fíjense: lo resolví con un agente de IA. Eso no siempre fue así."
-->

---
class: is-dark
---

# De escribir código a diseñar el entorno

<div class="route mt-10" style="grid-template-columns: repeat(3, 1fr); --line: linear-gradient(90deg, var(--l-pink) 0 33%, var(--l-orange) 33% 66%, var(--l-blue) 66%)">
  <div class="stop" style="--c: var(--l-pink)"><i /><b>Hace ~2 años</b><span>ChatGPT: copiar y pegar código.<br>Sin contexto del proyecto.</span></div>
  <div v-click class="stop" style="--c: var(--l-orange)"><i /><b>Migración a GitHub</b><span>Copilot dentro del repositorio.<br>Ayudaba, un poco.</span></div>
  <div v-click class="stop" style="--c: var(--l-blue)"><i /><b>Hoy</b><span>Agentes con el contexto<br>de todos mis proyectos.</span></div>
</div>

<p v-click class="big-quote !mt-14">Mi rol cambió: <span class="accent">arquitectura, reglas, dependencias y límites.</span></p>

<!--
GIRO · minuto ~19
ARRANQUE: "Les voy a contar cómo cambió mi forma de trabajar en unos dos años."
- 1. ChatGPT: copiar pedazos de código, buscar bugs · sin contexto del proyecto.
- [clic] 2. Migré un proyecto viejo a GitHub → Copilot en el repo · ayudaba un poco.
- [clic] 3. Agentes + Claude → darles la información de todos mis proyectos.
- [clic] Mi rol cambió.
PUENTE: "¿Qué significa diseñar el entorno?"
-->

---

# Diseñar el entorno

<p class="soft !mt-0 !mb-6">Que cada agente sepa…</p>

<div class="grid grid-cols-3 gap-5">
  <v-clicks>
    <div class="panel flex items-center gap-4"><Picto name="contexto" color="var(--l-blue)" /><span class="text-lg font-600">de dónde tomar la información</span></div>
    <div class="panel flex items-center gap-4"><Picto name="app" color="var(--l-blue)" /><span class="text-lg font-600">qué tecnología usar</span></div>
    <div class="panel flex items-center gap-4"><Picto name="persona" color="var(--l-blue)" /><span class="text-lg font-600">a quién hacer referencia</span></div>
    <div class="panel flex items-center gap-4"><Picto name="candado" color="var(--l-blue)" /><span class="text-lg font-600">qué límites tiene</span></div>
    <div class="panel flex items-center gap-4"><Picto name="diseno" color="var(--l-blue)" /><span class="text-lg font-600">qué diseño implementar</span></div>
    <div class="panel flex items-center gap-4"><Picto name="check" color="var(--l-blue)" /><span class="text-lg font-600">cómo probar y validar</span></div>
  </v-clicks>
</div>

<div v-click class="tools mt-10">
  <span>ChatGPT</span><span>Copilot</span><span>Claude</span><span>Impeccable</span><span>Playwright</span><span>Servidores MCP</span>
</div>

<p v-after class="soft !text-lg !mt-4">En apps de escritorio, aplicaciones web heredadas y herramientas web internas.</p>

<style>
.tools { display: flex; flex-wrap: wrap; gap: 0.6rem; }
.tools span { border: 2px solid var(--ink); border-radius: 999px; padding: 0.3rem 0.9rem; font-weight: 600; font-size: 1.05rem; }
</style>

<!--
- Creo un entorno: de dónde sacar info, qué tecnología, a quién preguntar, qué límites, qué diseño, cómo probar.
- [clic] Skills (Impeccable para diseño, Playwright para probar en el navegador) · servidores MCP · tokens personales con permisos limitados.
- Dejé de escribir la mayor parte del código a mano; escribo prompts bien definidos.
- Sin nombres de productos ni de la empresa.
PUENTE: "Suena a que la IA hace todo. No. La clave es cómo la controlo."
-->

---

# Cómo controlo la IA

<table class="ctrl">
  <thead><tr><th></th><th>Antes</th><th>Ahora</th></tr></thead>
  <tbody>
    <tr v-click><td><i style="--c: var(--l-pink)" />Contexto</td><td>Cada sesión empezaba de cero</td><td>Instrucciones versionadas en cada repo</td></tr>
    <tr v-click><td><i style="--c: var(--l-orange)" />Diseño</td><td>Pantallas inconsistentes</td><td>Reglas de diseño como código</td></tr>
    <tr v-click><td><i style="--c: var(--l-blue)" />Validación</td><td>Revisar a mano</td><td>Pruebas + pipelines + revisión</td></tr>
    <tr v-click><td><i style="--c: var(--l-purple)" />Aprendizaje</td><td>Un error se arreglaba y se olvidaba</td><td>Cada hallazgo se vuelve regla</td></tr>
    <tr v-click><td><i style="--c: var(--l-green)" />Límites</td><td>Acceso sin control</td><td>Solo lectura · mis credenciales · yo apruebo</td></tr>
  </tbody>
</table>

<p v-click class="big-quote accent !text-[1.6rem] !mt-6">La IA amplía lo que puedo construir, siempre que yo defina límites y valide el resultado.</p>

<style>
.ctrl { width: 100%; border-collapse: separate; border-spacing: 0 6px; font-size: 1.1rem; }
.ctrl th { text-align: left; color: var(--ink-soft); font-weight: 600; padding: 0 14px; border: 0; background: none; }
.ctrl td { background: #fff; padding: 9px 14px; border: 0; }
.ctrl td:first-child { font-weight: 700; border-radius: 10px 0 0 10px; display: flex; align-items: center; gap: 10px; }
.ctrl td:last-child { border-radius: 0 10px 10px 0; font-weight: 600; }
.ctrl td i { width: 14px; height: 14px; border-radius: 50%; border: 4px solid var(--c); }
.ctrl tr { background: none !important; }
</style>

<!--
ARRANQUE: "Les comparto cómo lo controlo, porque ahí está la ingeniería."
- [clic por fila] Contexto · Diseño (elegir opciones visuales antes de programar) · Validación · Aprendizaje ("nunca mostrar texto técnico") · Límites.
- Si no puedo explicar un cambio, no entra.
- No compartan con una IA contraseñas, datos personales ni código o documentos confidenciales.
PUENTE: "Antes de mostrarlo en vivo, dos ideas para llevarse."
-->

---
class: is-dark
---

# No necesitas saberlo todo para empezar

<div class="grid grid-cols-2 gap-8">
  <div v-click>
    <h2 class="accent">Si vas empezando</h2>
    <p class="soft">Si no ves para qué sirve una materia, no concluyas que no eres capaz. A veces falta tiempo y contexto.</p>
  </div>
  <div v-click>
    <h2 class="accent">Si vas avanzado</h2>
    <p class="soft">Integra, colabora, explica tus decisiones y revisa el impacto de lo que construyes.</p>
  </div>
</div>

<p v-click class="!mt-8 text-xl">Reto: <strong>1 habilidad técnica + 1 habilidad humana</strong> este semestre.</p>

<p v-click class="big-quote !mt-8">Tus dudas no significan que no seas capaz.<br><span class="soft">Muchas veces significan que todavía no ves cómo se conectan las piezas.</span></p>

<!--
ARRANQUE: "Quiero cerrar con dos ideas para dos momentos de la carrera."
- [clic] Empezando · [clic] Avanzados.
- No hay receta que garantice trabajo; estas bases sí construyen sistemas reales.
- [clic] Reto: 1 técnica + 1 humana.
- [clic] Frase central.
- Taller hoy 15:45 · Aula C24.
PUENTE: "Ahora sí, vamos a verlo en vivo."
-->

---

# Demo · CampusFest

<div class="grid grid-cols-[1fr_1fr] gap-10 items-start">
  <div>
    <p class="!mt-0 soft">Los eventos sin costo dicen <strong>“$0”</strong>.</p>
    <h2 class="!mt-4 !mb-3">Regla</h2>
    <v-clicks>
      <p>Precio 0 → <strong>“Gratis”</strong></p>
      <p>Otro precio → “$” + número <span class="soft">(50 → “$50”)</span></p>
      <p>No cambiar nada más</p>
    </v-clicks>
  </div>
  <div v-click class="panel">
    <h2 class="!mb-3">¿Cómo sabremos si acertó?</h2>
    <p class="flex items-center gap-3"><Picto name="check" color="var(--l-green)" :size="36" /> Normal: minisumo → <strong>$50</strong></p>
    <p class="flex items-center gap-3"><Picto name="check" color="var(--l-green)" :size="36" /> Límite: Posada → <strong>Gratis</strong></p>
  </div>
</div>

<!--
15:05 · 3 min observar en el navegador: "¿Qué ven raro?" (antes de esta diapositiva, cambia al navegador).
15:08 · 2 min criterio: regla y pruebas ANTES de pedirle algo a la IA.
"Ya sabemos cómo comprobar si la IA acertó."
-->

---

# Demo · Prompt acotado

```text
Tengo esta función en JavaScript de una app ficticia de eventos:

export function formatPrice(price) {
  return `$${price}`;
}

Regla: si el precio es 0 debe regresar "Gratis". Cualquier otro precio
se muestra como "$" seguido del número (50 → "$50").
No cambies el nombre ni los parámetros de la función. No agregues dependencias.
Responde solo con la función corregida y dos pruebas con node:test:
un caso normal (50) y un caso límite (0).
```

<p v-click class="!mt-6 text-xl">Contexto · regla · lo que <strong>no</strong> debe hacer · cómo se comprueba.</p>

<!--
15:10 · Pega el prompt en ChatGPT.
Mientras responde: "le di contexto, una regla y lo que NO debe hacer".
Si falla: return price === 0 ? 'Gratis' : `$${price}`;
15:14 · VS Code → reemplaza → Ctrl+S → F5 → comprobar $50 y Gratis.
"Lo comprobé yo. Si no puedo explicar el cambio, no entra."
-->

---

# ¿Y si la IA se equivocaba?

<p class="soft !mt-0 !mb-10">En un equipo no se revisa solo a ojo: un pipeline decide si el cambio llega a producción.</p>

<div class="route" style="grid-template-columns: repeat(4, 1fr); --line: linear-gradient(90deg, var(--l-blue), var(--l-orange), var(--l-purple), var(--l-green))">
  <div class="stop" style="--c: var(--l-blue)"><i /><b>Validar</b><span>pruebas</span></div>
  <div class="stop" style="--c: var(--l-orange)"><i /><b>Compilar</b><span>el sitio</span></div>
  <div class="stop" style="--c: var(--l-purple)"><i /><b>Respaldar</b><span>el código</span></div>
  <div class="stop" style="--c: var(--l-green)"><i /><b>Publicar</b><span>solo si todo pasa</span></div>
</div>

<div v-click class="panel !mt-12 flex items-center gap-5">
  <Picto name="pipeline" color="var(--ink)" :size="64" />
  <div>
    <p class="!m-0 text-2xl font-700">Taller hoy · 15:45 · Aula C24</p>
    <p class="!m-0 soft">“Del código a la entrega: automatiza pruebas con GitHub Actions” · quedan 7 errores · se vale la IA · el juez es el pipeline</p>
  </div>
</div>

<!--
15:17 · "¿Y si arreglaba el precio pero rompía otra cosa?"
- En un equipo: pruebas automáticas + pipeline.
- [clic] Invitación al taller.
DESPUÉS DE LA CONFERENCIA: git checkout -- src/js/logic.js (dejar el bug para el taller).
PUENTE: "¿Preguntas?"
-->

---
class: is-dark
---

<div class="h-full grid grid-cols-[1.4fr_1fr] gap-12 items-center">
  <div>
    <h1 class="!text-[4rem]">¿Preguntas?</h1>
    <p class="soft text-xl">Tus dudas no significan que no seas capaz.</p>
    <p class="!mt-10 text-lg">Taller · <strong>15:45 · Aula C24</strong></p>
  </div>
  <div class="grid justify-items-center gap-3">
    <img src="/img/qr-linkedin.svg" alt="QR a LinkedIn de Diego Ibarra" class="qr">
    <span class="soft">LinkedIn · Diego Ibarra</span>
  </div>
</div>

<style>
.qr { width: 15rem; height: 15rem; border-radius: 14px; background: #fff; padding: 0.6rem; }
</style>

<!--
- ¿IA quita trabajo? Cambia tareas; entender, limitar, revisar y comunicar siguen siendo de personas.
- ¿Qué aprendo? Lógica, datos, redes, Git, pruebas → luego una pila.
- ¿Primer trabajo? Proyectos que puedas explicar, colaborar, prácticas.
- ¿Qué IA usas? ChatGPT, Copilot, Claude, agentes · el método se queda.
- ¿Tu empresa? No hablo de temas internos.
- Si no sé: "Prefiero no inventar; así lo investigaría…"
15:30 · "Gracias. Los espero 15:45 en el Aula C24."
-->
