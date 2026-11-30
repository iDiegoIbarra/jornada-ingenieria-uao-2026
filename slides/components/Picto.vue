<script setup lang="ts">
// Pictograma tipo metro: cuadro redondeado del color de la línea con un ícono blanco.
const props = defineProps<{ name: string; color?: string; size?: number }>()

const ICONS: Record<string, string> = {
  terminal: '<path d="M5 7l5 5-5 5"/><path d="M13 17h6"/>',
  red: '<circle cx="12" cy="5" r="2.5"/><circle cx="5" cy="18" r="2.5"/><circle cx="19" cy="18" r="2.5"/><path d="M12 7.5v4M12 11.5 6.5 16M12 11.5l5.5 4.5"/>',
  datos: '<ellipse cx="12" cy="6" rx="7" ry="3"/><path d="M5 6v12c0 1.7 3.1 3 7 3s7-1.3 7-3V6"/><path d="M5 12c0 1.7 3.1 3 7 3s7-1.3 7-3"/>',
  app: '<rect x="3" y="4" width="18" height="16" rx="2.5"/><path d="M3 9h18"/><circle cx="6.5" cy="6.5" r=".6" fill="currentColor"/><circle cx="9" cy="6.5" r=".6" fill="currentColor"/>',
  juego: '<path d="M7 7h10a5 5 0 0 1 4.6 7l-1.2 2.8a2.5 2.5 0 0 1-4.2.6L14 15h-4l-2.2 2.4a2.5 2.5 0 0 1-4.2-.6L2.4 14A5 5 0 0 1 7 7Z"/><path d="M7.5 10v3M6 11.5h3"/>',
  caja: '<rect x="3" y="9" width="18" height="11" rx="2"/><path d="M7 9V5h10v4"/><path d="M8 14h3M14 14h2"/>',
  contexto: '<path d="M4 5h11l5 5v9a1 1 0 0 1-1 1H4a1 1 0 0 1-1-1V6a1 1 0 0 1 1-1Z"/><path d="M15 5v5h5"/><path d="M7 13h8M7 16h5"/>',
  diseno: '<circle cx="12" cy="12" r="9"/><circle cx="8.5" cy="10" r="1.3" fill="currentColor"/><circle cx="12" cy="7.5" r="1.3" fill="currentColor"/><circle cx="15.5" cy="10" r="1.3" fill="currentColor"/><path d="M12 21a3 3 0 0 1 0-6h2"/>',
  check: '<path d="m5 12.5 4.5 4.5L19 7.5"/>',
  regla: '<path d="M4 4h16v16H4z"/><path d="M8 9h8M8 13h8M8 17h5"/>',
  candado: '<rect x="5" y="10" width="14" height="10" rx="2"/><path d="M8 10V7a4 4 0 0 1 8 0v3"/>',
  persona: '<circle cx="12" cy="8" r="4"/><path d="M4 21a8 8 0 0 1 16 0"/>',
  robot: '<rect x="4" y="8" width="16" height="12" rx="3"/><path d="M12 8V4"/><circle cx="12" cy="3" r="1"/><circle cx="9" cy="14" r="1.2" fill="currentColor"/><circle cx="15" cy="14" r="1.2" fill="currentColor"/>',
  pipeline: '<circle cx="5" cy="12" r="2.5"/><circle cx="12" cy="12" r="2.5"/><circle cx="19" cy="12" r="2.5"/><path d="M7.5 12h2M14.5 12h2"/>',
  pregunta: '<circle cx="12" cy="12" r="9"/><path d="M9.5 9.5a2.5 2.5 0 1 1 3.5 2.3c-.6.3-1 .9-1 1.6v.6"/><circle cx="12" cy="17" r=".7" fill="currentColor"/>',
}
</script>

<template>
  <span class="picto" :style="{ background: props.color ?? 'var(--ink)', width: `${props.size ?? 52}px`, height: `${props.size ?? 52}px` }">
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" v-html="ICONS[props.name] ?? ''" />
  </span>
</template>

<style scoped>
.picto {
  display: inline-grid;
  place-items: center;
  border-radius: 14px;
  color: #fff;
  flex: none;
}
.picto svg { width: 58%; height: 58%; }
</style>
