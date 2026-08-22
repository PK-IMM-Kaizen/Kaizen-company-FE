<script setup lang="ts">
definePageMeta({
  layout: 'kaizen'
})

const SERVICES = [
  {
    icon: 'ph:palette-duotone',
    name: 'Desain Grafis & Identitas Visual',
    desc: 'Pembuatan logo, brand identity, poster, banner, infografis, dan materi desain lainnya oleh tim desainer Kaizen yang terlatih.',
    deliverables: ['Logo & Brand Kit', 'Materi Promosi', 'Infografis', 'Desain Sosial Media'],
  },
  {
    icon: 'ph:camera-duotone',
    name: 'Produksi Konten & Media',
    desc: 'Pembuatan konten foto, video, dan audio untuk kebutuhan media sosial, presentasi, dokumentasi, dan kampanye digital.',
    deliverables: ['Fotografi', 'Videografi', 'Podcast Production', 'Konten Medsos'],
  },
  {
    icon: 'ph:code-block-duotone',
    name: 'Pengembangan Digital',
    desc: 'Jasa pembuatan website, landing page, dan solusi digital sederhana yang efektif untuk organisasi, komunitas, dan usaha kecil.',
    deliverables: ['Website Organisasi', 'Landing Page', 'Profil Digital', 'Dokumentasi Web'],
  },
  {
    icon: 'ph:microphone-stage-duotone',
    name: 'Manajemen Acara & Event',
    desc: 'Perencanaan, koordinasi, dan eksekusi acara mulai dari seminar, workshop, talkshow, hingga pameran dan pentas seni.',
    deliverables: ['Konsep Acara', 'Koordinasi Vendor', 'Dokumentasi Event', 'Evaluasi Pasca Acara'],
  },
  {
    icon: 'ph:pen-nib-duotone',
    name: 'Penulisan & Konten Kreatif',
    desc: 'Layanan penulisan artikel, copywriting, caption media sosial, naskah, dan konten teks lainnya dengan pendekatan yang komunikatif.',
    deliverables: ['Artikel & Blog', 'Copywriting', 'Caption Medsos', 'Naskah & Script'],
  },
  {
    icon: 'ph:presentation-chart-duotone',
    name: 'Pelatihan & Workshop',
    desc: 'Fasilitasi pelatihan keterampilan spesifik: desain, konten, public speaking, kepemimpinan, dan kewirausahaan untuk komunitas dan organisasi.',
    deliverables: ['Pelatihan Desain', 'Workshop Konten', 'Public Speaking', 'Pelatihan Wirausaha'],
  },
]
</script>

<template>
  <div class="font-sans">
    <section class="bg-canvas pt-24 pb-16 relative overflow-hidden">
      <div class="absolute top-0 right-1/4 w-96 h-96 bg-brand/5 rounded-full blur-3xl pointer-events-none"></div>

      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 relative z-10">
        <span class="text-brand text-xs font-bold tracking-widest uppercase">Jasa & Kapabilitas</span>
        <h1 class="mt-3 text-4xl sm:text-5xl font-extrabold text-white">Layanan</h1>
        <p class="mt-4 text-white/50 max-w-xl text-sm leading-relaxed">
          Layanan profesional yang ditawarkan oleh tim Kaizen Company — dikerjakan oleh kader-kader terlatih dengan dedikasi penuh.
        </p>
      </div>
    </section>

    <section class="bg-canvas border-t border-white/[0.06] py-16 pb-24">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">

        <div class="grid md:grid-cols-2 lg:grid-cols-3 gap-6">
          <div
              v-for="s in SERVICES"
              :key="s.name"
              class="group relative overflow-hidden p-6 rounded-xl bg-white/[0.03] border border-white/[0.06] transition-all duration-300 hover:-translate-y-1 hover:border-brand/30 hover:shadow-2xl hover:shadow-brand/5 flex flex-col"
          >
            <div class="absolute inset-0 bg-gradient-to-br from-brand/10 via-transparent to-transparent opacity-0 group-hover:opacity-100 transition-opacity duration-500 pointer-events-none"></div>

            <div class="relative z-10 w-12 h-12 rounded-lg bg-white/5 flex items-center justify-center mb-6 group-hover:bg-brand/20 transition-colors duration-300">
              <Icon :name="s.icon" class="text-2xl text-white/60 group-hover:text-brand group-hover:scale-110 transition-all duration-300" />
            </div>

            <h3 class="relative z-10 font-bold text-white text-base mb-3 group-hover:text-brand transition-colors duration-300 leading-snug">{{ s.name }}</h3>
            <p class="relative z-10 text-sm text-white/40 leading-relaxed mb-6 flex-1">{{ s.desc }}</p>

            <div class="relative z-10 border-t border-white/[0.06] pt-5 mt-auto">
              <div class="text-[10px] text-white/30 font-bold uppercase tracking-widest mb-3">Deliverables</div>
              <div class="flex flex-wrap gap-2">
                <span
                    v-for="d in s.deliverables"
                    :key="d"
                    class="text-[11px] font-medium text-white/50 bg-white/[0.04] border border-white/[0.06] px-2.5 py-1 rounded-md group-hover:border-white/10 group-hover:text-white/70 transition-colors"
                >
                  {{ d }}
                </span>
              </div>
            </div>
          </div>
        </div>

        <div class="mt-20 relative overflow-hidden rounded-2xl bg-brand/10 border border-brand/20 p-10 sm:p-12 text-center flex flex-col items-center">
          <div class="absolute -top-24 -left-24 w-48 h-48 bg-brand/20 blur-3xl rounded-full"></div>
          <div class="absolute -bottom-24 -right-24 w-48 h-48 bg-brand/20 blur-3xl rounded-full"></div>

          <Icon name="ph:chat-teardrop-text-duotone" class="text-5xl text-brand mb-4 relative z-10" />

          <h3 class="text-2xl font-extrabold text-white mb-3 relative z-10">Kebutuhan Custom?</h3>
          <p class="text-white/60 text-sm mb-8 max-w-lg mx-auto relative z-10 leading-relaxed">
            Kebutuhanmu belum tercantum di atas? Kami sangat terbuka untuk berdiskusi dan merancang solusi digital maupun kreatif yang tepat untuk proyekmu.
          </p>

          <a
              href="mailto:kaizen@immkaizen.org"
              class="relative z-10 group inline-flex items-center gap-2 bg-brand text-white font-bold px-8 py-3.5 rounded-lg hover:bg-brand-dark transition-all duration-300 text-sm shadow-lg shadow-brand/20 hover:shadow-brand/40"
          >
            Diskusikan Proyekmu
            <Icon name="ph:arrow-right-bold" class="group-hover:translate-x-1 transition-transform" />
          </a>
        </div>

      </div>
    </section>
  </div>
</template>