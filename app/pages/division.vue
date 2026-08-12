<script setup lang="ts">
const divisions = [
  {
    id: '1',
    name: 'Bidang Organisasi',
    description: 'Fokus pada pengembangan struktur, administrasi, dan sistem keorganisasian untuk memastikan roda organisasi IMM Kaizen berjalan secara optimal dan profesional.',
    photo: 'https://images.unsplash.com/photo-1517048676732-d65bc937f952?q=80&w=800&auto=format&fit=crop',
    color: '#E07B1A' // Oranye
  },
  {
    id: '2',
    name: 'Bidang Kaderisasi',
    description: 'Bertanggung jawab atas proses rekrutmen, pembinaan, dan pengembangan kapasitas kader (Darul Arqam Dasar) demi mencetak generasi pemimpin masa depan yang berintegritas tinggi.',
    photo: 'https://images.unsplash.com/photo-1522071820081-009f0129c71c?q=80&w=800&auto=format&fit=crop',
    color: '#CC1021' // Merah
  },
  {
    id: '3',
    name: 'Bidang Keilmuan',
    description: 'Menumbuhkan iklim akademis dan tradisi intelektual melalui kajian rutin, bedah buku, dan diskusi tematik guna memperkuat nalar kritis kader di era modern.',
    photo: 'https://images.unsplash.com/photo-1532012197267-da84d127e765?q=80&w=800&auto=format&fit=crop',
    color: '#F5C400' // Kuning
  }
]
</script>

<template>
  <div>
    <div class="py-14 bg-[#C8102E]">
      <div class="max-w-7xl mx-auto px-4 sm:px-6">
        <div class="text-xs font-bold uppercase tracking-widest mb-2 text-white/60 font-['Montserrat',sans-serif]">
          Struktur Organisasi
        </div>
        <h1 class="text-3xl font-black text-white font-['Montserrat',sans-serif]">
          Profil Bidang
        </h1>
      </div>
    </div>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 py-16">
      <div class="space-y-8">

        <div
            v-for="(div, idx) in divisions"
            :key="div.id"
            class="rounded overflow-hidden border border-[#E0DEDC]"
        >
          <div class="grid grid-cols-1 lg:grid-cols-2">

            <div
                class="overflow-hidden min-h-[240px] bg-[#eee]"
                :class="idx % 2 === 1 ? 'lg:order-2' : ''"
            >
              <img
                  :src="div.photo"
                  :alt="div.name"
                  class="w-full h-full object-cover min-h-[240px]"
              />
            </div>

            <div
                class="p-8 flex flex-col justify-center"
                :class="idx % 2 === 1 ? 'lg:order-1' : ''"
            >
              <div class="flex items-center gap-3 mb-4">
                <div class="w-8 h-1 rounded" :style="{ backgroundColor: div.color }"></div>
                <span
                    class="text-xs font-bold uppercase tracking-widest font-['Montserrat',sans-serif]"
                    :style="{ color: div.color }"
                >
                  Bidang {{ String(idx + 1).padStart(2, '0') }}
                </span>
              </div>

              <h2 class="text-xl font-black mb-4 font-['Montserrat',sans-serif]">
                {{ div.name }}
              </h2>

              <p class="text-sm leading-relaxed text-[#555]">
                {{ div.description }}
              </p>
            </div>

          </div>
        </div>

      </div>
    </div>
  </div>
</template>

