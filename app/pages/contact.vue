<script setup lang="ts">
const contactChannels = [
  {
    icon: 'mdi:instagram',
    platform: 'Instagram',
    handle: '@imm_kaizen',
    link: 'https://www.instagram.com/imm_kaizen/',
    desc: 'Ikuti kami untuk update kegiatan terbaru',
    color: '#E1306C',
  },
  {
    icon: 'mdi:email-outline',
    platform: 'Email',
    handle: 'immkaizen@email.com',
    link: 'mailto:immkaizen@email.com',
    desc: 'Kirimkan pertanyaan atau surat resmi',
    color: 'var(--primary)',
  },
  {
    icon: 'mdi:tiktok',
    platform: 'TikTok',
    handle: '@immkaizen',
    link: 'https://tiktok.com/@immkaizen',
    desc: 'Konten kreatif dan dokumentasi kegiatan',
    color: 'var(--ink)',
  },
]
</script>

<template>
  <div class="bg-[var(--background)] min-h-screen">
    <div class="py-14 bg-[var(--primary)]">
      <div class="max-w-7xl mx-auto px-4 sm:px-6">
        <div class="section-label mb-2 !text-white/70">
          Hubungi Kami
        </div>
        <h1 class="text-3xl font-black text-white font-display">
          Kontak Resmi
        </h1>
      </div>
    </div>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 py-16">
      <div class="grid grid-cols-1 lg:grid-cols-2 gap-12">

        <div>
          <div class="section-label mb-3">
            Kanal Komunikasi Resmi
          </div>
          <h2 class="text-xl font-black mb-8 font-display text-[var(--text-primary)]">
            Mari terhubung bersama kami
          </h2>

          <div class="space-y-4">
            <div
                v-for="item in contactChannels"
                :key="item.platform"
                class="flex items-start gap-4 p-4 rounded-xl border border-[var(--border)] bg-[var(--card)] transition-all hover:shadow-sm"
            >
              <div class="w-12 h-12 flex items-center justify-center rounded-lg flex-shrink-0 bg-[var(--surface-2)]">
                <Icon :name="item.icon" class="w-6 h-6" :style="{ color: item.color }" />
              </div>

              <div class="flex-1">
                <div class="flex items-center gap-2 mb-1">
                  <h4 class="font-bold text-sm font-display text-[var(--text-primary)]">
                    {{ item.platform }}
                  </h4>
                </div>
                <a
                    :href="item.link"
                    target="_blank"
                    rel="noopener noreferrer"
                    class="text-sm font-bold font-sans hover:underline transition-all"
                    :style="{ color: item.color }"
                >
                  {{ item.handle }}
                </a>
                <p class="text-xs mt-1 text-[var(--text-secondary)] leading-relaxed">
                  {{ item.desc }}
                </p>
              </div>
            </div>
          </div>
        </div>

        <div>
          <div class="section-label mb-3">
            Lokasi
          </div>
          <h2 class="text-xl font-black mb-6 font-display text-[var(--text-primary)]">
            Alamat Sekretariat
          </h2>

          <div class="rounded-xl overflow-hidden mb-6 bg-[var(--surface-2)] h-[320px] border border-[var(--border)] relative shadow-sm group">
            <iframe
                src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3957.821360699042!2d112.78018257500021!3d-7.261163471342671!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x2dd7fa0170425785%3A0x1b1f9bc97af325d7!2sUniversitas%20Muhammadiyah%20Surabaya!5e0!3m2!1sid!2sid!4v1715000000000!5m2!1sid!2sid"
                width="100%"
                height="100%"
                style="border:0;"
                allowfullscreen="false"
                loading="lazy"
                referrerpolicy="no-referrer-when-downgrade"
                class="absolute inset-0 grayscale transition-all duration-500 group-hover:grayscale-0"
            ></iframe>
          </div>

          <div class="p-5 rounded-xl bg-[var(--surface)] border border-[var(--border)] flex gap-4">
            <Icon name="mdi:map-marker-radius" class="w-8 h-8 flex-shrink-0 text-[var(--primary)] mt-1" />
            <div>
              <h4 class="font-bold text-sm mb-2 font-display text-[var(--text-primary)]">
                Sekretariat IMM Kaizen
              </h4>
              <p class="text-sm leading-relaxed text-[var(--text-secondary)]">
                Fakultas Teknik, Universitas Muhammadiyah Surabaya <br />
                Jl. Sutorejo No.59, Dukuh Sutorejo, Kec. Mulyorejo, Surabaya, Jawa Timur 60113 <br /><br />
              </p>
            </div>
          </div>
        </div>

      </div>
    </div>
  </div>
</template>