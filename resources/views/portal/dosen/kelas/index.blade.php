@extends('layouts.portal')

@section('title', 'Kelas Saya')

@section('content')
    {{-- BANNER SELAMAT DATANG: khusus halaman Kelas Saya sesuai referensi desain terbaru --}}
    @php
        $namaDosenBanner = trim((string) (auth('web')->user()?->nama ?? ''));
    @endphp
    <section
        class="relative mb-7 overflow-hidden rounded-2xl border border-emerald-100 border-l-[10px] border-l-emerald-700 bg-[#DDF3E9] px-5 py-6 shadow-sm sm:px-8 sm:py-7"
        aria-label="Ucapan selamat datang">
        <div class="relative z-10 flex flex-col items-start justify-between gap-5 sm:flex-row sm:items-center sm:gap-4">
            <div class="max-w-2xl min-w-0">
                <p
                    class="mb-1 text-xl font-extrabold leading-tight tracking-tight text-emerald-800 sm:text-2xl lg:text-[28px]">
                    Selamat datang kembali,
                </p>
                <h2 class="text-2xl font-extrabold leading-tight tracking-tight text-slate-900 sm:text-3xl">
                    Bapak/Ibu {{ $namaDosenBanner !== '' ? $namaDosenBanner : 'Dosen' }}! <span aria-hidden="true">👋</span>
                </h2>
                <p class="mt-3 max-w-xl text-sm leading-relaxed text-slate-700 sm:text-base">
                    Semoga aktivitas mengajar, membimbing, dan melaksanakan kegiatan akademik hari ini berjalan lancar.
                </p>
            </div>

            {{-- Ilustrasi SVG tertanam agar tidak bergantung pada URL atau layanan eksternal --}}
            <div class="w-full max-w-[290px] shrink-0 self-center sm:w-[34%] sm:max-w-[340px] sm:self-end">
                <svg class="h-auto w-full" viewBox="0 0 420 190" role="img"
                    aria-label="Ilustrasi gedung pendidikan, buku, dan topi wisuda" xmlns="http://www.w3.org/2000/svg">
                    <path d="M0 171C75 142 139 151 206 166C278 182 341 143 420 151V190H0V171Z" fill="#B8E5D2" />
                    <path d="M28 151C40 126 46 109 42 92C62 102 70 121 66 146" fill="#83C9AC" />
                    <path d="M47 145C48 121 61 105 82 98C78 121 66 139 47 145Z" fill="#69B995" />
                    <path d="M368 155C366 130 378 111 397 101C400 125 388 144 368 155Z" fill="#69B995" />
                    <path d="M380 150C385 126 400 114 416 113C411 135 399 147 380 150Z" fill="#83C9AC" />
                    <g opacity=".96">
                        <path d="M164 142V69L205 38L247 69V142H164Z" fill="#A8D9C9" />
                        <path d="M155 72L205 31L256 72H155Z" fill="#D0EDE2" />
                        <path d="M193 48V26L205 12L217 26V48H193Z" fill="#B9E1D3" />
                        <path d="M188 142V105C188 95 196 87 205 87C214 87 222 95 222 105V142H188Z" fill="#EAF8F2" />
                        <path d="M174 84H186V98H174V84ZM224 84H237V98H224V84Z" fill="#EAF8F2" />
                        <path d="M173 108H181V120H173V108ZM229 108H237V120H229V108Z" fill="#EAF8F2" />
                    </g>
                    <g transform="translate(242 88)">
                        <path d="M18 53H151L166 65H5L18 53Z" fill="#075F49" />
                        <path d="M14 39H153L165 52H4L14 39Z" fill="#0B8060" />
                        <path d="M22 29H143L153 39H14L22 29Z" fill="#F5FBF8" />
                        <path d="M10 66H164L151 79H22L10 66Z" fill="#EAF5F0" />
                        <path d="M17 79H158L148 89H27L17 79Z" fill="#0A6B50" />
                        <path d="M24 88H151L142 96H33L24 88Z" fill="#D5EDE3" />
                        <path d="M42 27L87 7L139 27L89 48L42 27Z" fill="#064E43" />
                        <path d="M87 7L139 27L89 48L42 27L87 7Z" fill="#08765A" />
                        <path d="M139 27V48" stroke="#D6A84C" stroke-width="3" stroke-linecap="round" />
                        <path d="M139 48C132 54 134 62 140 65C146 61 146 54 139 48Z" fill="#D6A84C" />
                        <path d="M88 11L96 14" stroke="#F5D47A" stroke-width="3" stroke-linecap="round" />
                    </g>
                </svg>
            </div>
        </div>
    </section>

    <!-- HEADER HALAMAN -->
    <div class="mb-8">
        <p class="text-sm font-bold text-siakad-active mb-1 uppercase tracking-wider">Portal Dosen</p>
        <h1 class="text-2xl font-bold text-slate-800">Kelas Saya</h1>
        <p class="text-sm text-slate-500 mt-1">Daftar kelas yang ditugaskan kepada Anda sebagai koordinator atau pengajar.
        </p>
    </div>

    <!-- KARTU FILTER -->
    <div class="rounded-xl bg-white p-6 shadow-sm border border-slate-200 mb-8">
        <h2 class="text-sm font-bold text-slate-800 mb-4 flex items-center gap-2">
            <svg class="h-4 w-4 text-slate-400" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                <path stroke-linecap="round" stroke-linejoin="round"
                    d="M3 4a1 1 0 011-1h16a1 1 0 011 1v2.586a1 1 0 01-.293.707l-6.414 6.414a1 1 0 00-.293.707V17l-4 4v-6.586a1 1 0 00-.293-.707L3.293 7.293A1 1 0 013 6.586V4z" />
            </svg>
            Filter Kelas
        </h2>

        <form method="get" action="{{ route('portal.dosen.kelas.index') }}"
            class="grid grid-cols-1 sm:grid-cols-12 gap-5 items-end">

            <div class="sm:col-span-6 w-full">
                <label for="q" class="block text-xs font-bold text-slate-700 mb-2 uppercase tracking-wider">Kode atau
                    Nama Mata Kuliah</label>
                <div class="relative">
                    <svg class="absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-slate-400" fill="none"
                        viewBox="0 0 24 24" stroke="currentColor">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                            d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
                    </svg>
                    <input id="q" type="search" name="q" maxlength="100" value="{{ $filter['q'] ?? '' }}"
                        placeholder="Ketik kata kunci..."
                        class="w-full rounded-lg border border-slate-300 bg-slate-50 py-2.5 pl-10 pr-4 text-sm text-slate-800 outline-none transition-all focus:border-siakad-dark focus:ring-1 focus:ring-siakad-dark focus:bg-white">
                </div>
            </div>

            <div class="sm:col-span-4 w-full">
                <label for="status" class="block text-xs font-bold text-slate-700 mb-2 uppercase tracking-wider">Status
                    Kelas</label>
                <select id="status" name="status"
                    class="w-full rounded-lg border border-slate-300 bg-slate-50 px-4 py-2.5 text-sm text-slate-800 outline-none transition-all focus:border-siakad-dark focus:ring-1 focus:ring-siakad-dark focus:bg-white">
                    <option value="">Semua status</option>
                    @foreach ($pilihanStatus as $nilai => $label)
                        <option value="{{ $nilai }}" @selected(($filter['status'] ?? '') === $nilai)>
                            {{ $label }}
                        </option>
                    @endforeach
                </select>
            </div>

            <div class="sm:col-span-2 flex gap-2 w-full">
                <button type="submit"
                    class="flex-1 rounded-lg bg-siakad-dark px-4 py-2.5 text-sm font-semibold text-white shadow-sm hover:bg-emerald-800 transition-colors">
                    Terapkan
                </button>
                <a href="{{ route('portal.dosen.kelas.index') }}"
                    class="flex-1 rounded-lg border border-slate-300 bg-white px-4 py-2.5 text-sm font-semibold text-slate-700 hover:bg-slate-50 transition-colors flex items-center justify-center shadow-sm">
                    Reset
                </a>
            </div>
        </form>

        @if ($errors->any())
            <div class="mt-5 rounded-lg bg-rose-50 border border-rose-200 p-4 text-rose-800 text-sm shadow-sm"
                role="alert">
                <strong class="font-bold flex items-center gap-2 mb-2">
                    <svg class="h-4 w-4 text-rose-500" fill="none" viewBox="0 0 24 24" stroke="currentColor"
                        stroke-width="2">
                        <path stroke-linecap="round" stroke-linejoin="round"
                            d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
                    </svg>
                    Periksa kembali filter Anda:
                </strong>
                <ul class="list-disc list-inside ml-6 text-xs">
                    @foreach ($errors->all() as $pesan)
                        <li>{{ $pesan }}</li>
                    @endforeach
                </ul>
            </div>
        @endif
    </div>

    <!-- KARTU TABEL DATA -->
    <div class="rounded-xl bg-white shadow-sm border border-slate-200 overflow-hidden w-full">
        <div class="border-b border-slate-200 bg-slate-50/50 px-6 py-4 flex items-center justify-between">
            <h2 class="text-sm font-bold text-slate-800">Daftar Kelas Penugasan</h2>
        </div>

        <div class="overflow-x-auto">
            <table class="w-full text-left text-sm text-slate-600 border-collapse min-w-[800px]">
                <thead class="border-b border-slate-200 bg-slate-50 text-xs uppercase text-slate-500">
                    <tr>
                        <th scope="col" class="px-6 py-4 font-semibold">Kelas & Mata Kuliah</th>
                        <th scope="col" class="px-6 py-4 font-semibold">Periode</th>
                        <th scope="col" class="px-6 py-4 font-semibold text-center">Status</th>
                        <th scope="col" class="px-6 py-4 font-semibold text-center" title="Jumlah Peserta">Peserta
                        </th>
                        <th scope="col" class="px-6 py-4 font-semibold text-center" title="Jadwal Aktif">Jadwal</th>
                        <th scope="col" class="px-6 py-4 font-semibold text-center" title="Jumlah Pertemuan">Sesi</th>
                        <th scope="col" class="px-6 py-4 font-semibold text-center" title="Jumlah Kegiatan">Kegiatan
                        </th>
                        <th scope="col" class="px-6 py-4 font-semibold text-right">Aksi</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-slate-100">
                    @forelse ($kelas as $item)
                        <tr class="hover:bg-slate-50/80 transition-colors group">
                            <td class="px-6 py-4">
                                <strong
                                    class="font-bold text-slate-800 font-mono text-sm block group-hover:text-siakad-dark transition-colors">{{ $item->kode }}</strong>
                                <span class="text-slate-700 block mt-1">{{ $item->nama_mk_snapshot }}</span>
                                <span
                                    class="text-xs text-slate-400 font-medium block mt-0.5 border-t border-slate-100 pt-0.5 inline-block">{{ str_replace('.', ',', $item->sks_snapshot) }}
                                    SKS</span>
                            </td>

                            <td class="px-6 py-4">
                                <div class="font-semibold text-slate-800">
                                    {{ $item->rombel?->periodeAkademik?->kode ?? '—' }}</div>
                                @if ($item->rombel?->kode)
                                    <span class="text-xs text-slate-500 mt-1 block">Rombel: <span
                                            class="font-mono text-slate-700">{{ $item->rombel->kode }}</span></span>
                                @endif
                            </td>

                            <td class="px-6 py-4 text-center">
                                @php
                                    $statusLabel = $pilihanStatus[$item->status] ?? $item->status;
                                    $badgeClass =
                                        strtolower($statusLabel) === 'aktif'
                                            ? 'bg-emerald-50 text-emerald-700 border-emerald-200'
                                            : 'bg-slate-100 text-slate-600 border-slate-200';
                                @endphp
                                <span
                                    class="inline-flex items-center rounded-full border px-2.5 py-1 text-[10px] font-bold uppercase tracking-wider {{ $badgeClass }}">
                                    {{ $statusLabel }}
                                </span>
                            </td>

                            <td class="px-6 py-4 text-center font-mono font-medium text-slate-700">
                                {{ number_format($item->jumlah_peserta, 0, ',', '.') }}
                            </td>

                            <td class="px-6 py-4 text-center font-mono font-medium text-slate-700">
                                {{ number_format($item->jumlah_jadwal_aktif, 0, ',', '.') }}
                            </td>

                            <td class="px-6 py-4 text-center font-mono font-medium text-slate-700">
                                {{ number_format($item->jumlah_pertemuan, 0, ',', '.') }}
                            </td>

                            <td class="px-6 py-4 text-center font-mono font-medium text-slate-700">
                                {{ number_format($item->jumlah_kegiatan, 0, ',', '.') }}
                            </td>

                            <td class="px-6 py-4 text-right">
                                <a href="{{ route('portal.dosen.kelas.show', $item->id) }}"
                                    class="inline-flex items-center gap-1.5 text-sm font-semibold text-siakad-dark hover:text-emerald-500 transition-colors">
                                    Detail
                                    <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor"
                                        stroke-width="2">
                                        <path stroke-linecap="round" stroke-linejoin="round"
                                            d="M17 8l4 4m0 0l-4 4m4-4H3" />
                                    </svg>
                                </a>
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="8" class="px-6 py-12 text-center">
                                <div
                                    class="inline-flex items-center justify-center h-12 w-12 rounded-full bg-slate-100 mb-4">
                                    <svg class="h-6 w-6 text-slate-400" fill="none" viewBox="0 0 24 24"
                                        stroke="currentColor">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                            d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z" />
                                    </svg>
                                </div>
                                <p class="text-sm font-bold text-slate-700">Belum ada kelas penugasan</p>
                                <p class="mt-1 text-xs text-slate-500">Anda belum ditugaskan sebagai koordinator atau
                                    pengajar pada kelas mana pun.</p>
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>

        @if ($kelas->hasPages())
            <div class="px-6 py-4 border-t border-slate-200 bg-slate-50/50">
                {{ $kelas->links() }}
            </div>
        @endif
    </div>
@endsection
