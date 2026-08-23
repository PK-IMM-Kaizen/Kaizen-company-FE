<script setup lang="ts">
const contactChannels = [
  {
    icon: '📸',
    platform: 'Instagram',
    handle: '@immkaizen_official',
    desc: 'Ikuti kami untuk update kegiatan terbaru',
    color: '#E1306C',
    placeholder: true,
  },
  {
    icon: '💬',
    platform: 'WhatsApp',
    handle: '+62 8xx-xxxx-xxxx',
    desc: 'Hubungi pengurus aktif melalui WhatsApp',
    color: '#25D366',
    placeholder: true,
  },
  {
    icon: '✉️',
    platform: 'Email',
    handle: 'immkaizen@email.com',
    desc: 'Kirimkan pertanyaan atau surat resmi',
    color: '#C8102E',
    placeholder: true,
  },
  {
    icon: '🎵',
    platform: 'TikTok',
    handle: '@immkaizen',
    desc: 'Konten kreatif dan dokumentasi kegiatan',
    color: '#000000',
    placeholder: true,
  },
]
</script>

<template>
  <div>
    <div class="py-14 bg-[#C8102E]">
      <div class="max-w-7xl mx-auto px-4 sm:px-6">
        <div class="text-xs font-bold uppercase tracking-widest mb-2 text-white/60 font-['Montserrat',sans-serif]">
          Hubungi Kami
        </div>
        <h1 class="text-3xl font-black text-white font-['Montserrat',sans-serif]">
          Kontak Resmi
        </h1>
      </div>
    </div>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 py-16">
      <div class="grid grid-cols-1 lg:grid-cols-2 gap-12">

        <div>
          <div class="text-xs font-bold uppercase tracking-widest mb-3 text-[#C8102E] font-['Montserrat',sans-serif]">
            Kanal Komunikasi Resmi
          </div>
          <h2 class="text-xl font-black mb-8 font-['Montserrat',sans-serif]">
            Kami siap menjawab pertanyaan Anda
          </h2>

          <div class="space-y-4">
            <div
                v-for="item in contactChannels"
                :key="item.platform"
                class="flex items-start gap-4 p-4 rounded border border-[#E0DEDC] bg-white"
            >
              <div class="w-10 h-10 flex items-center justify-center rounded text-xl flex-shrink-0 bg-[#F7F6F5]">
                {{ item.icon }}
              </div>
              <div class="flex-1">
                <div class="flex items-center gap-2">
                  <h4 class="font-bold text-sm font-['Montserrat',sans-serif]">
                    {{ item.platform }}
                  </h4>
                  <span
                      v-if="item.placeholder"
                      class="text-xs px-1.5 py-0.5 rounded bg-[#FFF3CD] text-[#856404] font-semibold font-['Montserrat',sans-serif]"
                  >
                    Placeholder
                  </span>
                </div>
                <p
                    class="text-sm font-semibold font-['Inter',sans-serif]"
                    :style="{ color: item.color }"
                >
                  {{ item.handle }}
                </p>
                <p class="text-xs mt-0.5 text-[#888]">
                  {{ item.desc }}
                </p>
              </div>
            </div>
          </div>

          <div class="mt-6 p-4 rounded text-xs bg-[#FFF8E7] border border-[#F0E4B0] text-[#7A5C00]">
            <strong>Catatan:</strong> Informasi kontak di atas adalah placeholder. Data kontak resmi akan diperbarui setelah dikonfirmasi oleh pengurus.
          </div>
        </div>

        <div>
          <div class="text-xs font-bold uppercase tracking-widest mb-3 text-[#C8102E] font-['Montserrat',sans-serif]">
            Lokasi
          </div>
          <h2 class="text-xl font-black mb-6 font-['Montserrat',sans-serif]">
            Alamat Sekretariat
          </h2>

          <div class="rounded overflow-hidden mb-5 bg-[#F0EFEE] h-[280px] border border-[#E0DEDC] flex flex-col items-center justify-center gap-2">
            <span class="text-3xl">📍</span>
            <p class="text-sm font-bold font-['Montserrat',sans-serif]">Peta Lokasi</p>
            <p class="text-xs text-[#888]">Akan diintegrasikan dengan Google Maps</p>
          </div>

          <div class="p-4 rounded bg-[#F7F6F5] border border-[#E0DEDC]">
            <h4 class="font-bold text-sm mb-1 font-['Montserrat',sans-serif]">
              Sekretariat IMM Kaizen
            </h4>
            <p class="text-sm leading-relaxed text-[#666]">
              [Alamat sekretariat akan diisi sesuai data resmi]<br />
              Jam Operasional: Senin – Jumat, 09.00 – 16.00 WIB
            </p>
          </div>
        </div>

      </div>
    </div>
  </div>
</template>

