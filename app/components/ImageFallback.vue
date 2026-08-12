<script setup lang="ts">
defineProps({
  text: {
    type: String,
    default: 'Gambar belum tersedia'
  }
})
</script>

<template>
  <div class="w-full h-full bg-[var(--surface)] border border-[var(--border)] flex flex-col items-center justify-center text-[var(--text-secondary)]">
    <Icon name="lucide:image" class="w-8 h-8 mb-2 opacity-40" />
    <span class="text-[11px] font-medium font-sans uppercase tracking-wider text-center px-2 opacity-70">
      {{ text }}
    </span>
  </div>
</template>