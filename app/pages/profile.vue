<script setup lang="ts">
import { navigateTo } from '#app'

import logoImg from '~~/public/img/logo.jpg'

const historyData = [
  { year: '2019', event: 'Keberadaan IMM Kaizen terdokumentasi aktif. Pelaksanaan Teras Perkaderan di SMP Muhammadiyah 10 Surabaya di bawah pimpinan Ketum Artansyah Rahmatan Putra.' },
  { year: '2025', event: 'Tercatat secara eksplisit dalam dokumen resmi UMSurabaya sebagai wadah komisariat mahasiswa Fakultas Teknik.' },
  { year: '2026', event: 'Konsisten melaksanakan perkaderan (DAD), Baksos di berbagai wilayah Jawa Timur, dan Srawung Kader.' },
]

const infoData = [
  { label: 'Nama Resmi', value: 'PK IMM Kaizen' },
  { label: 'Basis Cabang', value: 'PC IMM Kota Surabaya' },
  { label: 'Koorkom', value: 'UM Surabaya' },
  { label: 'Fakultas', value: 'Fakultas Teknik' },
  { label: 'Tagline', value: '#kaderautentik' },
]
</script>

<template>
  <div class="bg-[var(--background)]">
    <div class="py-14 bg-[var(--brand)]">
      <div class="max-w-7xl mx-auto px-4 sm:px-6">
        <div class="section-label mb-2 !text-white/70">Tentang Kami</div>
        <h1 class="text-3xl font-display text-white">Profil Organisasi</h1>
      </div>
    </div>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 py-16">
      <div class="grid grid-cols-1 lg:grid-cols-3 gap-12">

        <div class="lg:col-span-2 space-y-10">

          <div>
            <div class="section-label mb-3">Identitas Organisasi</div>
            <h2 class="text-xl font-display text-[var(--text-primary)] mb-6">
              Pimpinan Komisariat IMM Kaizen
            </h2>

            <div
                class="rounded mb-6 flex items-center justify-center overflow-hidden relative h-[260px]"
                style="background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 50%, #1A0A0C 100%);"
            >
              <div
                  class="absolute left-0 top-0 bottom-0 w-1"
                  style="background: linear-gradient(180deg, var(--accent-light), var(--accent), var(--primary));"
              ></div>
              <img
                  :src="logoImg"
                  alt="Logo IMM Kaizen"
                  class="h-[200px] w-[200px] object-contain mix-blend-screen brightness-110 drop-shadow-[0_0_32px_rgba(224,123,26,0.4)]"
              />
              <div class="absolute bottom-4 right-6 text-right">
                <p class="text-white font-display font-bold text-lg">IMM KAIZEN</p>
                <p class="text-xs text-[var(--accent)] font-display font-semibold tracking-[0.1em]">
                  FAKULTAS TEKNIK UM SURABAYA
                </p>
              </div>
            </div>

            <p class="text-sm leading-relaxed mb-4 text-[var(--text-secondary)]">
              <strong>Pimpinan Komisariat (PK) Ikatan Mahasiswa Muhammadiyah (IMM) Kaizen</strong> adalah salah satu basis perkaderan tingkat komisariat di lingkungan Fakultas Teknik Universitas Muhammadiyah Surabaya (UM Surabaya). Kami hadir sebagai wadah perjuangan mahasiswa dalam proses perkaderan, pengembangan intelektual, dakwah, serta pengabdian kepada masyarakat.
            </p>
            <p class="text-sm leading-relaxed text-[var(--text-secondary)]">
              Nama <strong>"Kaizen"</strong> diambil dari filosofi Jepang yang bermakna <em>"perbaikan atau perubahan berkesinambungan menuju arah yang lebih baik"</em>. Filosofi ini mencerminkan komitmen organisasi untuk terus berkembang, meningkatkan kualitas diri kader, serta memberikan pelayanan terbaik dan berdampak luas kepada masyarakat.
            </p>
          </div>

          <div class="grid grid-cols-1 sm:grid-cols-2 gap-6">
            <div class="p-6 rounded border border-[var(--border)] bg-[var(--surface)]">
              <div class="w-8 h-1 rounded mb-3 bg-[var(--info)]"></div>
              <h3 class="font-display text-base text-[var(--text-primary)] mb-3">Profil & Gerakan</h3>
              <ul class="text-sm leading-relaxed text-[var(--text-secondary)] space-y-2 list-disc list-inside">
                <li>Berada di bawah naungan PC IMM Kota Surabaya & Koorkom UM Surabaya.</li>
                <li>Berbasis utama di lingkup Fakultas Teknik UM Surabaya.</li>
                <li>Mengusung identitas khas sebagai gerakan kader autentik.</li>
                <li>Menggunakan *tagline* dakwah sosial <span class="font-semibold">#kaderautentik</span> dan <span class="font-semibold">#1bytelebihdekat</span>.</li>
              </ul>
            </div>
            <div class="p-6 rounded border border-[var(--border)] bg-[var(--surface)]">
              <div class="w-8 h-1 rounded mb-3 bg-[var(--accent)]"></div>
              <h3 class="font-display text-base text-[var(--text-primary)] mb-3">Tradisi Perkaderan</h3>
              <ul class="text-sm leading-relaxed text-[var(--text-secondary)] space-y-2">
                <li><strong>Darul Arqam Dasar (DAD):</strong> Perkaderan formal dasar untuk internalisasi ideologi & moralitas.</li>
                <li><strong>Bakti Sosial (Baksos):</strong> Pengabdian masyarakat aktif, seperti di Bangkalan, Madura.</li>
                <li><strong>Srawung Kader:</strong> Forum diskusi dan silaturahmi gagasan merawat tradisi intelektual mahasiswa.</li>
              </ul>
            </div>
          </div>

          <div>
            <div class="section-label mb-3">Sejarah & Rekam Jejak</div>
            <p class="text-sm leading-relaxed mb-6 text-[var(--text-secondary)]">
              Meskipun tahun SK pendirian pertama masih dalam penelusuran, keberadaan IMM Kaizen telah terdokumentasi aktif paling tidak sejak tahun <strong>2019</strong> dan secara konsisten terus mencetak kader persyarikatan hingga saat ini.
            </p>
            <div class="space-y-4">
              <div
                  v-for="(item, i) in historyData"
                  :key="i"
                  class="flex gap-4 items-start"
              >
                <div class="flex-shrink-0 w-12 h-6 flex items-center justify-center rounded text-xs font-bold text-white bg-[var(--brand)] font-display">
                  {{ item.year }}
                </div>
                <p class="text-sm pt-0.5 text-[var(--text-secondary)] leading-relaxed">
                  {{ item.event }}
                </p>
              </div>
            </div>
          </div>
        </div>

        <div class="space-y-6">
          <div class="p-5 rounded border border-[var(--border)] bg-[var(--card)]">
            <h4 class="font-display text-sm text-[var(--text-primary)] mb-4">Info Organisasi</h4>
            <dl class="space-y-3">
              <div
                  v-for="info in infoData"
                  :key="info.label"
                  class="flex justify-between items-start gap-4 text-xs pb-2 border-b border-[var(--surface-2)] last:border-b-0 last:pb-0"
              >
                <dt class="text-[var(--text-muted)] font-display font-semibold">{{ info.label }}</dt>
                <dd class="font-semibold text-right text-[var(--text-primary)]">{{ info.value }}</dd>
              </div>
            </dl>
          </div>

          <div class="p-5 rounded bg-[var(--brand)] text-white">
            <h4 class="font-display text-sm mb-2 text-white">Bergabung dengan Kami</h4>
            <p class="text-xs mb-4 text-white/80 leading-relaxed">
              Tertarik menjadi bagian dari #kaderautentik Fakultas Teknik? Hubungi kami untuk informasi pendaftaran anggota baru.
            </p>
            <button
                @click="navigateTo('/contact')"
                class="w-full btn-primary !bg-white !text-[var(--brand)] hover:!bg-[var(--surface)] justify-center font-bold"
            >
              Hubungi Kami
            </button>
          </div>
        </div>

      </div>
    </div>
  </div>
</template>