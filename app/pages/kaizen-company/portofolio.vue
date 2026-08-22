<script setup lang="ts">
import { ref, computed } from 'vue'

definePageMeta({
  layout: 'kaizen'
})

const CATS = ['Semua', 'Desain', 'Konten', 'Web', 'Event', 'Branding']

const WORKS = [
  { cat: 'Desain', title: '[Nama Proyek A]', client: '[Klien / Mitra]', year: '[Tahun]', img: 'https://images.unsplash.com/photo-1611532736597-de2d4265fba3?w=700&h=500&fit=crop&auto=format', desc: 'Deskripsi singkat tentang proyek ini — apa yang dikerjakan, hasil yang dicapai.' },
  { cat: 'Konten', title: '[Nama Proyek B]', client: '[Klien / Mitra]', year: '[Tahun]', img: 'https://images.unsplash.com/photo-1504711434969-e33886168f5c?w=700&h=500&fit=crop&auto=format', desc: 'Produksi konten kreatif untuk kampanye media sosial yang menjangkau ribuan audiens.' },
  { cat: 'Web', title: '[Nama Proyek C]', client: '[Klien / Mitra]', year: '[Tahun]', img: 'https://images.unsplash.com/photo-1547658719-da2b51169166?w=700&h=500&fit=crop&auto=format', desc: 'Pengembangan website profesional dengan desain modern dan performa optimal.' },
  { cat: 'Event', title: '[Nama Proyek D]', client: '[Klien / Mitra]', year: '[Tahun]', img: 'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=700&h=500&fit=crop&auto=format', desc: 'Manajemen dan dokumentasi acara berskala besar yang dihadiri ratusan peserta.' },
  { cat: 'Branding', title: '[Nama Proyek E]', client: '[Klien / Mitra]', year: '[Tahun]', img: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=700&h=500&fit=crop&auto=format', desc: 'Pengembangan identitas visual menyeluruh dari logo hingga panduan merek.' },
  { cat: 'Desain', title: '[Nama Proyek F]', client: '[Klien / Mitra]', year: '[Tahun]', img: 'https://images.unsplash.com/photo-1586953208448-b95a79798f07?w=700&h=500&fit=crop&auto=format', desc: 'Desain materi cetak berkualitas tinggi untuk kampanye promosi organisasi.' },
]

const active = ref('Semua')

const filtered = computed(() => {
  if (active.value === 'Semua') return WORKS
  return WORKS.filter((w) => w.cat === active.value)
})
</script>

<template>
  <div class="font-sans">
    <section class="bg-canvas pt-24 pb-16">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <span class="text-brand text-xs font-bold tracking-widest uppercase">Karya</span>
        <h1 class="mt-3 text-4xl sm:text-5xl font-extrabold text-white">Portofolio</h1>
        <p class="mt-4 text-white/50 max-w-xl text-sm leading-relaxed">
          Karya-karya nyata yang lahir dari kolaborasi, kreativitas, dan dedikasi tim Kaizen Company.
        </p>
      </div>
    </section>

    <section class="bg-canvas border-t border-white/[0.06] py-4 sticky top-16 z-30">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex gap-2 flex-wrap">
        <button
            v-for="c in CATS"
            :key="c"
            @click="active = c"
            class="px-4 py-1.5 rounded-full text-xs font-bold transition-colors"
            :class="active === c ? 'bg-brand text-white' : 'bg-white/[0.06] text-white/50 hover:text-white hover:bg-white/10'"
        >
          {{ c }}
        </button>
      </div>
    </section>

    <section class="bg-canvas py-12 pb-24">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-5">
          <div
              v-for="w in filtered"
              :key="w.title"
              class="group relative rounded-xl overflow-hidden bg-neutral-900 cursor-pointer border border-white/[0.06] hover:border-brand/30 transition-all"
          >
            <div class="aspect-[4/3] overflow-hidden">
              <ImageFallback
                  :src="w.img"
                  :alt="w.title"
                  class="w-full h-full object-cover opacity-60 group-hover:opacity-90 group-hover:scale-105 transition-all duration-500"
              />
            </div>

            <div class="absolute inset-0 bg-gradient-to-t from-neutral-950 via-neutral-950/50 to-transparent" />

            <div class="absolute bottom-0 left-0 right-0 p-5">
              <div class="flex items-center gap-2 mb-2">
                <span class="text-[10px] font-bold text-brand bg-brand/10 border border-brand/20 px-2 py-0.5 rounded">{{ w.cat }}</span>
                <span class="text-[10px] text-white/30">{{ w.year }}</span>
              </div>
              <h3 class="font-bold text-white text-sm mb-1">{{ w.title }}</h3>
              <p class="text-xs text-white/40">{{ w.client }}</p>

              <p class="text-xs text-white/30 mt-2 leading-relaxed opacity-0 group-hover:opacity-100 transition-opacity duration-300">
                {{ w.desc }}
              </p>
            </div>
          </div>
        </div>

        <!-- Empty State (Jika tidak ada portofolio di kategori tersebut) -->
        <div v-if="filtered.length === 0" class="text-center py-24 flex flex-col items-center justify-center">
          <Icon name="ph:folder-open-duotone" class="text-5xl text-white/20 mb-4" />
          <p class="text-white/30">Belum ada karya dalam kategori ini.</p>
        </div>
      </div>
    </section>
  </div>
</template>