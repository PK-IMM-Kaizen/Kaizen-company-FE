<script setup lang="ts">
import { ref, computed } from 'vue'

definePageMeta({
  layout: 'kaizen'
})

const PRODUCTS = [
  { cat: 'Desain & Cetak', name: '[Nama Produk A]', desc: 'Deskripsi singkat produk — jenis, keunggulan, dan siapa yang cocok menggunakannya.', img: 'https://images.unsplash.com/photo-1611532736597-de2d4265fba3?w=600&h=400&fit=crop&auto=format', tags: ['Desain', 'Print'] },
  { cat: 'Produk Digital', name: '[Nama Produk B]', desc: 'Deskripsi singkat produk digital yang dihasilkan oleh tim Kaizen Company.', img: 'https://images.unsplash.com/photo-1547658719-da2b51169166?w=600&h=400&fit=crop&auto=format', tags: ['Digital', 'Template'] },
  { cat: 'Produk Kreatif', name: '[Nama Produk C]', desc: 'Produk kreatif hasil kolaborasi kader berbakat IMM Kaizen.', img: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600&h=400&fit=crop&auto=format', tags: ['Kreatif', 'Custom'] },
  { cat: 'Produk Digital', name: '[Nama Produk D]', desc: 'Solusi digital yang memudahkan kebutuhan individu maupun komunitas.', img: 'https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?w=600&h=400&fit=crop&auto=format', tags: ['Digital', 'App'] },
  { cat: 'Desain & Cetak', name: '[Nama Produk E]', desc: 'Produk cetak berkualitas dengan sentuhan desain yang khas Kaizen.', img: 'https://images.unsplash.com/photo-1586953208448-b95a79798f07?w=600&h=400&fit=crop&auto=format', tags: ['Print', 'Custom'] },
  { cat: 'Produk Kreatif', name: '[Nama Produk F]', desc: 'Karya kreatif yang mencerminkan nilai-nilai IMM Kaizen.', img: 'https://images.unsplash.com/photo-1586953208448-b95a79798f07?w=600&h=400&fit=crop&auto=format', tags: ['Kreatif', 'Merchandise'] },
]

const CATS = ['Semua', 'Desain & Cetak', 'Produk Digital', 'Produk Kreatif']

const active = ref('Semua')

const filtered = computed(() => {
  if (active.value === 'Semua') {
    return PRODUCTS
  }
  return PRODUCTS.filter(p => p.cat === active.value)
})
</script>

<template>
  <div class="font-sans">
    <section class="bg-canvas pt-24 pb-16">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <span class="text-brand text-xs font-bold tracking-widest uppercase">Katalog</span>
        <h1 class="mt-3 text-4xl sm:text-5xl font-extrabold text-white">Produk</h1>
        <p class="mt-4 text-white/50 max-w-xl text-sm leading-relaxed">
          Kumpulan produk yang dikurasi dan dikelola oleh tim Kaizen Company. Semua produk merupakan hasil karya dan kreativitas kader IMM Kaizen.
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

    <section class="bg-canvas py-16 pb-24">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">

        <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-5">
          <div
              v-for="p in filtered"
              :key="p.name"
              class="group rounded-xl bg-white/[0.03] border border-white/[0.06] overflow-hidden hover:border-brand/30 hover:bg-white/[0.05] transition-all flex flex-col"
          >
            <div class="aspect-[16/10] bg-neutral-900 overflow-hidden relative">
              <ImageFallback
                  :src="p.img"
                  :alt="p.name"
                  class="w-full h-full object-cover opacity-70 group-hover:opacity-100 group-hover:scale-105 transition-all duration-500"
              />
            </div>
            <div class="p-5 flex flex-col flex-1">
              <div class="flex items-center justify-between mb-3">
                <span class="text-xs text-brand font-bold">{{ p.cat }}</span>
                <div class="flex gap-1 flex-wrap justify-end">
                  <span
                      v-for="t in p.tags"
                      :key="t"
                      class="text-[10px] text-white/30 bg-white/5 px-2 py-0.5 rounded"
                  >
                    {{ t }}
                  </span>
                </div>
              </div>
              <h3 class="font-bold text-white text-sm mb-2 group-hover:text-brand transition-colors">{{ p.name }}</h3>
              <p class="text-xs text-white/40 leading-relaxed mb-4 flex-1">{{ p.desc }}</p>
              <button class="mt-auto w-full border border-white/10 text-white/60 text-xs font-semibold py-2 rounded-lg hover:border-brand hover:text-brand transition-colors">
                Lihat Detail
              </button>
            </div>
          </div>
        </div>

        <div class="mt-16 text-center p-10 rounded-xl bg-brand/10 border border-brand/20 relative overflow-hidden flex flex-col items-center">
          <div class="absolute top-0 left-0 right-0 h-1/2 bg-gradient-to-b from-brand/10 to-transparent pointer-events-none"></div>

          <Icon name="ph:package-duotone" class="text-5xl text-brand mb-4 relative z-10" />

          <h3 class="text-white text-lg font-bold mb-2 relative z-10">Ingin produkmu masuk katalog?</h3>
          <p class="text-white/60 text-sm mb-6 relative z-10">Kader IMM Kaizen dapat mengajukan produk untuk dikurasi dan dipasarkan.</p>

          <a href="mailto:kaizen@immkaizen.org" class="relative z-10 inline-flex items-center gap-2 bg-brand text-white text-xs font-bold px-5 py-2.5 rounded-lg hover:bg-brand-dark transition-colors">
            Hubungi tim Kaizen
            <Icon name="ph:arrow-right-bold" />
          </a>
        </div>

      </div>
    </section>
  </div>
</template>