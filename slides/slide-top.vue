<script setup lang="ts">
// Línea de estaciones abajo en cada diapositiva: marca la sección actual (capa encima de cada diapositiva).
import { computed } from 'vue'
import { useSlideContext } from '@slidev/client'

const { $page } = useSlideContext()

const SECTIONS = [
  { label: 'Bases', color: 'var(--l-pink)', pages: [2, 3] },
  { label: 'Práctica', color: 'var(--l-orange)', pages: [4] },
  { label: 'El error', color: 'var(--l-purple)', pages: [5, 6] },
  { label: 'IA', color: 'var(--l-blue)', pages: [7, 8, 9] },
  { label: 'Cierre', color: 'var(--l-green)', pages: [10] },
  { label: 'Demo', color: 'var(--l-pink)', pages: [11, 12, 13] },
  { label: 'Preguntas', color: 'var(--l-sky)', pages: [14] },
]
const DARK_PAGES = [1, 7, 10, 14]

const current = computed(() => SECTIONS.findIndex((s) => s.pages.includes($page.value)))
const dark = computed(() => DARK_PAGES.includes($page.value))
</script>

<template>
  <div v-if="current >= 0" class="progress" :class="{ dark }">
    <div v-for="(section, i) in SECTIONS" :key="section.label" class="station" :class="{ done: i < current, now: i === current }" :style="{ '--c': section.color }">
      <i />
      <span>{{ section.label }}</span>
    </div>
  </div>
</template>

<style scoped>
.progress {
  position: absolute;
  left: 3.4rem;
  right: 3.4rem;
  bottom: 1.1rem;
  display: grid;
  grid-template-columns: repeat(7, 1fr);
  font-family: "Outfit", system-ui, sans-serif;
}
.progress::before {
  content: "";
  position: absolute;
  left: 6px;
  right: 6px;
  top: 5px;
  height: 3px;
  border-radius: 2px;
  background: #cfd3da;
}
.progress.dark::before { background: #3a3c44; }
.station { position: relative; display: flex; align-items: center; gap: 6px; }
.station i {
  width: 13px;
  height: 13px;
  border-radius: 50%;
  background: var(--ground, #eef0f3);
  border: 3px solid #b9bec7;
  transition: transform 300ms cubic-bezier(0.16, 1, 0.3, 1);
}
.dark .station i { background: #15161a; border-color: #4a4c55; }
.station span { font-size: 0.7rem; font-weight: 600; color: #8b8f98; }
.station.done i { border-color: var(--c); }
.station.now i { border-color: var(--c); background: var(--c); transform: scale(1.35); }
.station.now span { color: #15161a; font-weight: 700; }
.dark .station.now span { color: #fff; }
</style>
