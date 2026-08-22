<script setup lang="ts">
definePageMeta({
  layout: 'kaizen'
})

const CAPABILITIES = [
  { icon: 'ph:palette-duotone', area: 'Visual Design', skills: ['Logo Design', 'UI/UX', 'Illustration', 'Layout'], level: 'Intermediate–Advanced' },
  { icon: 'ph:camera-duotone', area: 'Photography & Video', skills: ['Event Photography', 'Portrait', 'Video Editing', 'Motion Graphics'], level: 'Intermediate' },
  { icon: 'ph:desktop-duotone', area: 'Web Development', skills: ['HTML/CSS', 'React', 'Landing Page', 'WordPress'], level: 'Beginner–Intermediate' },
  { icon: 'ph:pen-nib-duotone', area: 'Content & Copywriting', skills: ['Artikel', 'Caption', 'Press Release', 'Script'], level: 'Intermediate–Advanced' },
  { icon: 'ph:chart-bar-duotone', area: 'Research & Data', skills: ['Riset Literatur', 'Survey', 'Analisis Data', 'Visualisasi Data'], level: 'Intermediate' },
  { icon: 'ph:microphone-stage-duotone', area: 'Public Speaking & Training', skills: ['Facilitation', 'MC', 'Pelatihan Kader', 'Workshop'], level: 'Intermediate–Advanced' },
]

const TEAM_ROLES = [
  { role: 'Creative Director', count: '[X]', desc: 'Mengarahkan visi kreatif dan estetika setiap output Kaizen.' },
  { role: 'Graphic Designer', count: '[X]+', desc: 'Tim desainer yang mengerjakan berbagai kebutuhan visual.' },
  { role: 'Content Creator', count: '[X]+', desc: 'Spesialis konten untuk platform digital dan media cetak.' },
  { role: 'Web Developer', count: '[X]', desc: 'Developer yang menangani proyek digital dan website.' },
  { role: 'Fotografer / Videografer', count: '[X]', desc: 'Tim dokumentasi visual untuk berbagai event dan proyek.' },
  { role: 'Event Coordinator', count: '[X]', desc: 'Koordinator acara berpengalaman dalam berbagai skala event.' },
]
</script>

<template>
  <div class="font-sans">
    <section class="bg-canvas pt-24 pb-16">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <span class="text-brand text-xs font-bold tracking-widest uppercase">Sumber Daya</span>
        <h1 class="mt-3 text-4xl sm:text-5xl font-extrabold text-white">Tim & Kapabilitas</h1>
        <p class="mt-4 text-white/50 max-w-xl text-sm leading-relaxed">
          Kaizen Company digerakkan oleh kader-kader IMM Kaizen dengan beragam keahlian. Ini bukan sekadar tim — ini komunitas talenta yang terus berkembang.
        </p>
      </div>
    </section>

    <section class="bg-canvas border-t border-white/[0.06] py-16">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <h2 class="text-xl font-extrabold text-white mb-8">Area Kapabilitas</h2>
        <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-5">
          <div
              v-for="c in CAPABILITIES"
              :key="c.area"
              class="group p-6 rounded-xl bg-white/[0.03] border border-white/[0.06] hover:border-brand/20 hover:bg-white/[0.05] transition-all"
          >
            <Icon :name="c.icon" class="text-4xl mb-4 text-white/80 group-hover:text-brand transition-colors" />

            <h3 class="font-bold text-white text-sm mb-1 group-hover:text-brand transition-colors">{{ c.area }}</h3>
            <div class="text-[10px] text-white/30 font-medium mb-4">{{ c.level }}</div>
            <div class="flex flex-wrap gap-1.5">
              <span
                  v-for="s in c.skills"
                  :key="s"
                  class="text-[10px] text-white/50 bg-white/[0.04] border border-white/[0.06] px-2 py-0.5 rounded"
              >
                {{ s }}
              </span>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="bg-canvas border-t border-white/[0.06] py-16">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <h2 class="text-xl font-extrabold text-white mb-8">Komposisi Tim</h2>
        <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-4">
          <div
              v-for="r in TEAM_ROLES"
              :key="r.role"
              class="flex items-start gap-4 p-5 rounded-xl bg-white/[0.02] border border-white/[0.05]"
          >
            <div class="text-2xl font-extrabold text-brand min-w-[3rem]">{{ r.count }}</div>
            <div>
              <div class="font-bold text-white text-sm mb-1">{{ r.role }}</div>
              <div class="text-xs text-white/40 leading-relaxed">{{ r.desc }}</div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="bg-canvas border-t border-white/[0.06] py-16 pb-24">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="max-w-2xl mx-auto text-center flex flex-col items-center">
          <Icon name="ph:fire-duotone" class="text-5xl text-brand mb-6" />

          <h2 class="text-2xl font-extrabold text-white mb-4">Bergabung sebagai Kader Kaizen</h2>
          <p class="text-white/40 text-sm leading-relaxed mb-8">
            Kaizen Company terbuka bagi seluruh kader IMM Kaizen yang ingin mengembangkan kompetensi dan berkontribusi melalui proyek nyata. Tidak ada batas — hanya semangat untuk terus berkembang.
          </p>
          <a
              href="mailto:kaizen@immkaizen.org"
              class="inline-flex items-center gap-2 border border-white/15 text-white/70 hover:border-brand hover:text-brand text-sm font-bold px-7 py-3 rounded-lg transition-colors"
          >
            Daftarkan Minatmu
          </a>
        </div>
      </div>
    </section>
  </div>
</template>