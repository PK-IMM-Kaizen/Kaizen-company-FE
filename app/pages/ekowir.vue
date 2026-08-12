<script setup lang="ts">
import { ref, computed } from 'vue'

const categories = ['Semua', 'Pakaian', 'Aksesori', 'Stationery']
const activeCategory = ref('Semua')

const products = [
  {
    id: 1,
    name: 'PDH Resmi IMM Kaizen',
    category: 'Pakaian',
    description: 'Kemeja PDH bahan American Drill berkualitas tinggi, nyaman dipakai untuk kegiatan formal maupun lapangan.',
    price: 135000,
    available: true,
    image: 'https://images.unsplash.com/photo-1598033129183-c4f50c736f10?q=80&w=600&auto=format&fit=crop'
  },
  {
    id: 2,
    name: 'Gantungan Kunci Akrilik',
    category: 'Aksesori',
    description: 'Gantungan kunci akrilik 2 sisi dengan desain logo eksklusif IMM Kaizen.',
    price: 12000,
    available: true,
    image: 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?q=80&w=600&auto=format&fit=crop'
  },
  {
    id: 3,
    name: 'Notebook Custom Kaizen',
    category: 'Stationery',
    description: 'Buku catatan bergaris ukuran A5 dengan sampul hardcover eksklusif.',
    price: 35000,
    available: false,
    image: 'https://images.unsplash.com/photo-1544816155-12df9643f363?q=80&w=600&auto=format&fit=crop'
  },
  {
    id: 4,
    name: 'Tote Bag Kanvas',
    category: 'Aksesori',
    description: 'Tote bag berbahan kanvas tebal dengan perekat velcro dan sablon bertema Kaizen.',
    price: 45000,
    available: true,
    image: 'https://images.unsplash.com/photo-1597484661643-2f5fef640dd1?q=80&w=600&auto=format&fit=crop'
  }
]

// Computed property untuk memfilter produk secara otomatis & reaktif
const filteredProducts = computed(() => {
  if (activeCategory.value === 'Semua') {
    return products
  }
  return products.filter(p => p.category === activeCategory.value)
})
</script>

<template>
  <div class="bg-[var(--background)] min-h-screen">
    <div class="py-14 bg-primary-brand">
      <div class="max-w-7xl mx-auto px-4 sm:px-6">
        <div class="text-xs font-bold uppercase tracking-widest mb-2 text-white/70 font-display">
          Bidang Ekonomi & Kewirausahaan
        </div>
        <h1 class="text-3xl font-black text-white mb-2 font-display">
          Katalog Produk Ekowir
        </h1>
        <p class="text-sm text-white/80 font-sans">
          Produk resmi IMM Kaizen — katalog & informasi pemesanan
        </p>
      </div>
    </div>

    <div class="py-4 bg-yellow-50 border-b border-yellow-200">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 flex items-start gap-3">
        <Icon name="lucide:info" class="w-4 h-4 text-yellow-700 mt-0.5 shrink-0" />
        <p class="text-xs text-yellow-800 font-sans leading-relaxed">
          <strong>Cara Memesan:</strong> Hubungi kami melalui WhatsApp atau Instagram untuk melakukan pemesanan produk. Halaman ini bersifat katalog informatif.
        </p>
      </div>
    </div>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 py-12">
      <div class="flex gap-2 flex-wrap mb-8">
        <button
            v-for="cat in categories"
            :key="cat"
            @click="activeCategory = cat"
            class="text-xs px-5 py-2 rounded-full font-bold transition-all font-display border"
            :class="activeCategory === cat
              ? 'bg-primary-brand text-white border-primary-brand shadow-sm'
              : 'bg-[var(--surface)] text-[var(--text-secondary)] border-[var(--border)] hover:bg-[var(--border)]'"
        >
          {{ cat }}
        </button>
      </div>

      <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-5">
        <div
            v-for="product in filteredProducts"
            :key="product.id"
            class="rounded-xl overflow-hidden bg-[var(--surface)] border border-[var(--border)] flex flex-col justify-between transition-shadow hover:shadow-md group"
        >
          <div>
            <div class="overflow-hidden relative aspect-square bg-[var(--background)]">
              <img
                  v-if="product.image"
                  :src="product.image"
                  :alt="product.name"
                  class="w-full h-full object-cover transition-transform duration-500 group-hover:scale-105"
              />
              <ImageFallback
                  v-else
                  text="Foto Produk"
                  class="w-full h-full"
              />

              <div
                  v-if="!product.available"
                  class="absolute inset-0 flex items-center justify-center bg-black/50 backdrop-blur-sm transition-all"
              >
                <span class="text-white text-xs font-bold px-3 py-1 rounded bg-black/60 font-display shadow-lg">
                  Habis Terjual
                </span>
              </div>
            </div>

            <div class="p-4">
              <p class="text-[10px] uppercase tracking-wider mb-1 text-[var(--text-secondary)] font-display font-bold">
                {{ product.category }}
              </p>
              <h3 class="font-bold text-sm leading-snug mb-2 font-display text-[var(--text-primary)]">
                {{ product.name }}
              </h3>
              <p class="text-xs leading-relaxed mb-3 text-[var(--text-secondary)] line-clamp-2 font-sans">
                {{ product.description }}
              </p>
            </div>
          </div>

          <div class="px-4 pb-4 flex items-center justify-between mt-auto">
            <span class="font-black text-base text-primary-brand font-display">
              Rp {{ product.price.toLocaleString('id-ID') }}
            </span>
            <span
                class="text-[10px] font-bold px-2 py-0.5 rounded font-display"
                :class="product.available ? 'bg-green-100 text-green-700' : 'bg-red-100 text-red-700'"
            >
              {{ product.available ? 'Tersedia' : 'Habis' }}
            </span>
          </div>
        </div>
      </div>

      <div v-if="filteredProducts.length === 0" class="text-center py-20">
        <p class="text-[var(--text-secondary)] font-display text-sm">Tidak ada produk dalam kategori ini.</p>
      </div>
    </div>

    <div class="py-16 bg-primary-brand text-white">
      <div class="max-w-3xl mx-auto px-4 sm:px-6 text-center">
        <div class="text-xs font-bold uppercase tracking-widest mb-3 text-white/70 font-display">
          Tertarik Memesan?
        </div>
        <h2 class="text-2xl font-black mb-4 font-display">
          Hubungi Bidang Ekowir IMM Kaizen
        </h2>
        <p class="text-sm mb-8 text-white/80 font-sans leading-relaxed max-w-lg mx-auto">
          Pemesanan saat ini dilakukan secara manual melalui kanal komunikasi resmi kami. Tim Ekowir siap melayani pertanyaan dan pesananmu!
        </p>

        <div class="flex flex-col sm:flex-row justify-center gap-4">
          <a
              href="https://wa.me/"
              target="_blank"
              class="flex items-center justify-center gap-2 px-6 py-3 bg-white text-primary-brand text-sm font-bold rounded-lg hover:bg-gray-100 transition-colors font-display shadow-sm"
          >
            <Icon name="mdi:whatsapp" class="w-5 h-5 text-green-500" />
            WhatsApp Ekowir
          </a>

          <a
              href="https://instagram.com/"
              target="_blank"
              class="flex items-center justify-center gap-2 px-6 py-3 border-2 border-white/30 text-white text-sm font-bold rounded-lg hover:bg-white/10 hover:border-white/50 transition-colors font-display"
          >
            <Icon name="lucide:instagram" class="w-4 h-4" />
            Instagram @immkaizen
          </a>
        </div>
      </div>
    </div>
  </div>
</template>