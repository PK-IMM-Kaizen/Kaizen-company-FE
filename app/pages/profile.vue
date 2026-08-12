<script setup lang="ts">
import { navigateTo } from '#app'

import logoImg from '~~/public/img/logo.jpg'

const historyData = [
  { year: '2017', event: '' },
  { year: '2019', event: '' },
  { year: '2021', event: '' },
  { year: '2023', event: '' },
  { year: '2026', event: 'Peluncuran Kaizen Company' },
]

const infoData = [
  { label: 'Nama Resmi', value: 'IMM Komisariat Kaizen' },
  { label: 'Tahun Berdiri', value: '2017' },
  { label: 'Status', value: 'Aktif' },
  { label: 'Anggota Aktif', value: '80+ Orang' },
  { label: 'Jumlah Bidang', value: '10 Bidang' },
]
</script>

<template>
  <div>
    <div class="py-14 bg-primary-brand">
      <div class="max-w-7xl mx-auto px-4 sm:px-6">
        <div class="section-label mb-2 text-white/60">Tentang Kami</div>
        <h1 class="text-3xl font-black text-white font-display">Profil Organisasi</h1>
      </div>
    </div>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 py-16">
      <div class="grid grid-cols-1 lg:grid-cols-3 gap-12">
        <div class="lg:col-span-2 space-y-10">

          <div>
            <div class="section-label mb-3">Identitas Organisasi</div>
            <h2 class="text-xl font-black mb-6 font-display">
              IMM Komisariat Kaizen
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
                <p class="text-white font-black text-lg font-display">IMM KAIZEN</p>
                <p class="text-xs text-[var(--accent)] font-display font-semibold tracking-[0.1em]">
                  KOMISARIAT KAIZEN
                </p>
              </div>
            </div>

            <p class="text-sm leading-relaxed mb-4 text-[var(--text-secondary)]">
              Lorem ipsum dolor sit amet, consectetur adipisicing elit. Aperiam consequuntur cupiditate dignissimos distinctio, eum eveniet maxime neque nobis odio sapiente sequi, similique totam voluptas? Laborum quae qui quibusdam quidem? Aliquam corporis delectus fugiat minima quam quibusdam quo ratione rem, tempore?
            </p>
            <p class="text-sm leading-relaxed text-[var(--text-secondary)]">
              Nama <strong>Kaizen</strong> diambil dari filosofi Jepang yang berarti "perbaikan berkesinambungan" — mencerminkan komitmen organisasi untuk terus berkembang dan meningkatkan kualitas diri serta pelayanan kepada masyarakat.
            </p>
          </div>

          <div class="grid grid-cols-1 sm:grid-cols-2 gap-6">
            <div class="p-6 rounded border border-[var(--border)] bg-[var(--surface)]">
              <div class="w-8 h-1 rounded mb-3 bg-primary-brand"></div>
              <h3 class="font-black text-base mb-2 font-display">Visi</h3>
              <p class="text-sm leading-relaxed text-[var(--text-secondary)]">
                [Visi organisasi akan diisi sesuai data resmi]
              </p>
            </div>
            <div class="p-6 rounded border border-[var(--border)] bg-[var(--surface)]">
              <div class="w-8 h-1 rounded mb-3 bg-[var(--warning)]"></div>
              <h3 class="font-black text-base mb-2 font-display">Misi</h3>
              <p class="text-sm leading-relaxed text-[var(--text-secondary)]">
                [Misi organisasi akan diisi sesuai data resmi]
              </p>
            </div>
          </div>

          <div>
            <div class="section-label mb-3">Sejarah Singkat</div>
            <div class="space-y-4">
              <div
                  v-for="(item, i) in historyData"
                  :key="i"
                  class="flex gap-4 items-start"
              >
                <div class="flex-shrink-0 w-12 h-6 flex items-center justify-center rounded text-xs font-black text-white bg-primary-brand font-display">
                  {{ item.year }}
                </div>
                <p class="text-sm pt-0.5 text-[var(--text-secondary)]">{{ item.event }}</p>
              </div>
            </div>
          </div>
        </div>

        <div class="space-y-6">
          <div class="p-5 rounded border border-[var(--border)] bg-[var(--card)]">
            <h4 class="font-black text-sm mb-4 font-display">Info Organisasi</h4>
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

          <div class="p-5 rounded bg-primary-brand text-white">
            <h4 class="font-black text-sm mb-2 font-display">Bergabung dengan Kami</h4>
            <p class="text-xs mb-4 text-white/80">
              Tertarik bergabung? Hubungi kami untuk informasi pendaftaran anggota baru.
            </p>
            <button
                @click="navigateTo('/contact')"
                class="w-full btn-primary !bg-white !text-primary-brand hover:!bg-[var(--surface)] justify-center font-bold"
            >
              Hubungi Kami
            </button>
          </div>
        </div>

      </div>
    </div>
  </div>
</template>

