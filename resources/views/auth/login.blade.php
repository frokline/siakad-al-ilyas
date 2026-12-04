<!DOCTYPE html>
<html lang="id">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="csrf-token" content="{{ csrf_token() }}">

    <title>SIAKAD ILYAS INSTITUTE - Sistem Informasi Akademik</title>
    <meta name="description"
        content="SIAKAD ILYAS INSTITUTE adalah portal akademik resmi untuk mahasiswa dan staf. Masuk ke sistem informasi akademik untuk mengakses layanan akademik secara online.">
    <meta name="robots" content="index, follow">
    <link rel="canonical" href="https://siakad.ilyasinstitut.com/">

    <meta property="og:type" content="website">
    <meta property="og:title" content="SIAKAD ILYAS INSTITUTE - Portal Akademik">
    <meta property="og:description" content="Portal akademik resmi ILYAS INSTITUTE untuk mahasiswa dan staf.">
    <meta property="og:url" content="https://siakad.ilyasinstitut.com/">
    <meta property="og:site_name" content="ILYAS INSTITUTE">

    <link rel="icon" type="image/png" sizes="512x512" href="{{ asset('images/favicon-rapi.png') }}?v=2">
    <script src="https://challenges.cloudflare.com/turnstile/v0/api.js" async defer></script>

    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap');

        :root {
            color-scheme: light;
            --ilyas-green: #075b46;
            --ilyas-green-dark: #064b3c;
            --ilyas-gold: #f3c34f;
            --field-bg: #edf2ff;
            --text-main: #20262d;
            --text-muted: #78818b;
        }

        *,
        *::before,
        *::after {
            box-sizing: border-box;
        }

        html {
            min-width: 320px;
            min-height: 100%;
            background: #123d34;
        }

        body.login-page {
            min-width: 320px;
            min-height: 100vh;
            margin: 0;
            color: var(--text-main);
            font-family: 'Inter', 'Segoe UI', Arial, sans-serif;
            -webkit-font-smoothing: antialiased;
            text-rendering: optimizeLegibility;
        }

        .login-shell {
            position: relative;
            display: grid;
            grid-template-columns: 54% 46%;
            align-items: stretch;
            width: 100%;
            min-height: 100vh;
            overflow: hidden;
            isolation: isolate;
            background-color: #123a32;
        }

        /*
         * Color grading background:
         * Foto tetap memenuhi seluruh layar. Lapisan ini hanya mengatur
         * tone warna, kontras, dan pencahayaan tanpa mengubah layout.
         */
        .login-shell::before {
            position: absolute;
            z-index: 0;
            inset: 0;
            background-image:
                linear-gradient(90deg,
                    rgba(4, 38, 32, .24) 0%,
                    rgba(5, 39, 33, .15) 52%,
                    rgba(4, 34, 29, .25) 100%),
                linear-gradient(180deg,
                    rgba(5, 29, 25, .08) 0%,
                    rgba(5, 29, 25, .12) 55%,
                    rgba(5, 29, 25, .22) 100%),
                radial-gradient(ellipse at 78% 14%,
                    rgba(243, 195, 79, .08) 0%,
                    rgba(243, 195, 79, 0) 40%),
                url("{{ asset('images/gedunghijau.jpeg') }}");
            background-position: center center;
            background-size: cover;
            background-repeat: no-repeat;
            content: '';
            filter: brightness(.86) contrast(1.08) saturate(.80);
            pointer-events: none;
            transform: scale(1.01);
        }

        /* Area foto dan identitas institut di sisi kiri. */
        .login-visual {
            position: relative;
            z-index: 1;
            min-width: 0;
            min-height: 100vh;
            /* Transparan agar grading foto konsisten di seluruh layar. */
            background: transparent;
        }

        .login-visual-image {
            display: none;
        }



        /* Area judul SIAKAD di kiri bawah */
        .visual-content {
            position: absolute;
            left: 36%;
            bottom: 7%;
            width: min(500px, 60%);
            padding: 16px 22px 18px;
            border-left: 4px solid var(--ilyas-gold);
            border-radius: 0 10px 10px 0;
            background: linear-gradient(90deg,
                    rgba(3, 35, 29, .76) 0%,
                    rgba(3, 35, 29, .42) 72%,
                    rgba(3, 35, 29, 0) 100%);
            color: #fff;
        }

        .visual-label {
            display: inline-flex;
            align-items: center;
            min-height: 34px;
            margin: 0 0 25px;
            padding: 7px 17px;
            border: 1px solid rgba(255, 255, 255, .2);
            border-radius: 999px;
            background: rgba(235, 244, 239, .28);
            color: #fff;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: .15px;
            text-transform: uppercase;
            backdrop-filter: blur(8px);
        }

        .visual-label::before {
            width: 7px;
            height: 7px;
            margin-right: 10px;
            border-radius: 50%;
            background: var(--ilyas-gold);
            content: '';
        }

        /* Tipografi judul mengikuti referensi klien: tebal, miring, dan bersih. */
        .visual-content h1 {
            margin: 0;
            color: #fff;
            font-family: 'Inter', 'Segoe UI', Arial, sans-serif;
            font-size: clamp(44px, 4.2vw, 58px);
            font-style: italic;
            font-weight: 800;
            letter-spacing: -2.2px;
            line-height: 1.02;
            text-shadow: 0 3px 12px rgba(0, 0, 0, .42);
        }

        .visual-content h1 span {
            display: block;
            margin-top: 3px;
            color: #fff;
            font-size: clamp(19px, 2.1vw, 26px);
            font-style: italic;
            font-weight: 700;
            letter-spacing: -.55px;
            line-height: 1.2;
            text-shadow: 0 2px 8px rgba(0, 0, 0, .48);
        }

        .visual-description {
            max-width: 410px;
            margin: 0;
            color: rgba(255, 255, 255, .94);
            font-size: 13.5px;
            font-weight: 400;
            line-height: 1.9;
        }

        .visual-rule {
            display: none;
        }

        /* Kartu login kanan. */
        .login-panel {
            position: relative;
            z-index: 2;
            align-self: center;
            min-width: 0;
            width: min(486px, calc(100% - 20px));
            margin: 18px 0 0;
            padding: 32px 34px 29px;
            border: 1px solid rgba(255, 255, 255, .72);
            border-radius: 15px;
            background: #fff;
            box-shadow: 0 18px 55px rgba(7, 26, 22, .22);
        }

        .login-brand {
            display: flex;
            justify-content: center;
            margin: 0 0 17px;
        }

        .login-logo {
            display: block;
            width: 55px;
            height: 65px;
            object-fit: contain;
        }

        .login-heading {
            margin: 0 0 23px;
            text-align: center;
        }

        .login-eyebrow {
            margin: 0 0 9px;
            color: #174f4c;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: .75px;
            line-height: 1.4;
            text-transform: uppercase;
        }

        .login-heading h2 {
            margin: 0 0 9px;
            color: #20262d;
            font-size: 25px;
            font-weight: 800;
            letter-spacing: -.85px;
            line-height: 1.25;
        }

        .login-heading>p:last-child {
            max-width: 365px;
            margin: 0 auto;
            color: #7b8188;
            font-size: 12.5px;
            line-height: 1.65;
        }

        .login-alert {
            margin: 0 0 15px;
            padding: 10px 12px;
            border: 1px solid #f0c7c7;
            border-radius: 8px;
            background: #fff3f3;
            color: #a62b2b;
            font-size: 12px;
            line-height: 1.5;
        }

        .login-form {
            display: flex;
            flex-direction: column;
            gap: 15px;
            width: 100%;
            min-width: 0;
            margin: 0;
        }

        .login-field {
            display: flex;
            flex-direction: column;
            width: 100%;
            min-width: 0;
            margin: 0;
        }

        .login-field>label {
            display: block;
            margin: 0 0 7px;
            color: #252a2e;
            font-size: 12.5px;
            font-weight: 700;
            line-height: 1.4;
        }

        .login-input-wrap {
            position: relative;
            display: flex;
            align-items: center;
            width: 100%;
            min-width: 0;
            height: 46px;
            overflow: hidden;
            border: 1px solid #d7deea;
            border-radius: 10px;
            background: var(--field-bg);
            box-shadow: inset 0 1px 2px rgba(26, 42, 66, .025);
            transition: border-color .18s ease, box-shadow .18s ease, background .18s ease;
        }

        .login-input-wrap:focus-within {
            border-color: #547d83;
            background: #f0f4ff;
            box-shadow: 0 0 0 3px rgba(12, 94, 75, .09);
        }

        .login-input-icon {
            position: relative;
            z-index: 1;
            flex: 0 0 auto;
            width: 17px;
            height: 17px;
            margin-left: 15px;
            color: #8c9aaa;
        }

        .login-input {
            display: block;
            flex: 1 1 0%;
            width: 0;
            min-width: 0;
            height: 44px;
            padding: 0 13px;
            border: 0;
            outline: 0;
            background: transparent;
            color: #343b43;
            font: inherit;
            font-size: 13px;
            line-height: normal;
            box-shadow: none;
        }

        .login-input::placeholder {
            color: #9aa3ae;
            opacity: 1;
        }

        .login-input-password {
            padding-right: 4px;
        }

        .password-toggle {
            display: grid;
            flex: 0 0 42px;
            place-items: center;
            width: 42px;
            height: 44px;
            padding: 0;
            border: 0;
            outline: 0;
            background: transparent;
            color: #8b9aab;
            cursor: pointer;
        }

        .password-toggle:hover {
            color: #315f5a;
        }

        .password-toggle:focus-visible {
            outline: 2px solid #6b9a8d;
            outline-offset: -5px;
            border-radius: 8px;
        }

        .password-toggle svg {
            display: block;
            width: 18px;
            height: 18px;
        }

        .login-options {
            display: flex;
            align-items: center;
            justify-content: flex-start;
            min-height: 20px;
            margin-top: -2px;
        }

        .login-check {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            color: #858b91;
            font-size: 11.5px;
            line-height: 1.4;
            cursor: pointer;
            user-select: none;
        }

        .login-check input {
            width: 15px;
            height: 15px;
            margin: 0;
            accent-color: var(--ilyas-green);
            cursor: pointer;
        }

        .login-form .block.mb-2 {
            margin-bottom: 7px;
        }

        .cf-turnstile {
            display: block;
            width: 100%;
            min-width: 0;
            min-height: 70px;
            max-width: 100%;
            overflow: visible;
        }

        .login-error {
            margin: 6px 0 0;
            overflow-wrap: anywhere;
            color: #c03939;
            font-size: 11.5px;
            line-height: 1.45;
        }

        .login-submit {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            width: 100%;
            min-height: 47px;
            margin: 0;
            padding: 11px 18px;
            border: 0;
            border-radius: 10px;
            background: linear-gradient(105deg, #08644d 0%, #075943 100%);
            box-shadow: 0 5px 10px rgba(4, 78, 58, .18);
            color: #fff;
            font-family: inherit;
            font-size: 12.5px;
            font-weight: 700;
            cursor: pointer;
            transition: transform .18s ease, box-shadow .18s ease, background .18s ease;
        }

        .login-submit:hover {
            transform: translateY(-1px);
            background: linear-gradient(105deg, #075943 0%, #064b3c 100%);
            box-shadow: 0 7px 14px rgba(4, 78, 58, .22);
        }

        .login-submit:active {
            transform: translateY(0);
        }

        .login-submit:focus-visible {
            outline: 3px solid rgba(9, 103, 78, .25);
            outline-offset: 3px;
        }

        .login-submit svg {
            width: 16px;
            height: 16px;
            color: var(--ilyas-gold);
        }

        .login-help {
            margin: 15px 0 0;
            color: #84909b;
            font-size: 10.5px;
            line-height: 1.65;
            text-align: center;
        }

        .login-footer {
            display: none;
        }

        @media (max-width: 1200px) and (min-width: 861px) {
            .login-shell {
                grid-template-columns: 51% 49%;
            }

            .login-panel {
                width: min(465px, calc(100% - 18px));
                padding-right: 29px;
                padding-left: 29px;
            }

            .visual-content {
                left: 27%;
                bottom: 7%;
                width: 68%;
                padding: 14px 18px;
            }

            .visual-content h1 {
                font-size: 43px;
            }

            .visual-content h1 span {
                font-size: 22px;
            }


        }

        @media (max-width: 860px) {
            .login-shell {
                display: flex;
                align-items: center;
                justify-content: center;
                min-height: 100vh;
                padding: 92px 16px 28px;
            }

            .login-shell::before {
                background-position: center center;
            }

            .login-visual {
                position: absolute;
                inset: 0;
                min-height: 100%;
                /* Gunakan grading global; jangan membuat sisi kiri lebih gelap. */
                background: transparent;
                pointer-events: none;
            }









            .visual-content {
                display: none;
            }

            .login-panel {
                width: min(486px, 100%);
                margin: 0 auto;
                padding: 29px 30px 27px;
            }
        }

        @media (max-width: 520px) {
            .login-shell {
                align-items: flex-start;
                padding: 84px 12px 18px;
            }

            .login-shell::before {
                background-position: 44% center;
            }









            .login-panel {
                width: 100%;
                padding: 25px 21px 23px;
                border-radius: 13px;
            }

            .login-brand {
                margin-bottom: 13px;
            }

            .login-logo {
                width: 49px;
                height: 58px;
            }

            .login-heading {
                margin-bottom: 20px;
            }

            .login-heading h2 {
                font-size: 22px;
            }

            .login-form {
                gap: 14px;
            }

            .login-help {
                font-size: 10px;
            }
        }

        @media (max-height: 760px) and (min-width: 861px) {
            .login-panel {
                margin-top: 0;
                padding-top: 23px;
                padding-bottom: 21px;
            }

            .login-brand {
                margin-bottom: 10px;
            }

            .login-logo {
                width: 48px;
                height: 56px;
            }

            .login-heading {
                margin-bottom: 16px;
            }

            .login-form {
                gap: 12px;
            }

            .login-help {
                margin-top: 11px;
            }
        }

        @media (prefers-reduced-motion: reduce) {

            *,
            *::before,
            *::after {
                scroll-behavior: auto !important;
                transition-duration: .01ms !important;
                animation-duration: .01ms !important;
                animation-iteration-count: 1 !important;
            }
        }


        /* =========================================
           LOGO KIRI ATAS — ATURAN FINAL
           Jarak tulisan dirapatkan dengan margin-left negatif.
        ========================================= */
        .visual-brand {
            position: absolute;
            top: 26px;
            left: clamp(24px, 7.1vw, 116px);
            display: flex;
            align-items: center;
            gap: 0;
            width: max-content;
            max-width: calc(100% - 40px);
            color: #fff;
            text-shadow: 0 2px 9px rgba(0, 0, 0, .25);
        }

        /* Kotak logo menjaga ukuran posisi; overflow memotong ruang kosong tepi PNG. */
        .visual-brand-mark {
            display: flex;
            flex: 0 0 58px;
            align-items: center;
            justify-content: center;
            width: 58px;
            height: 58px;
            overflow: hidden;
        }

        .visual-brand-logo {
            display: block;
            flex: 0 0 auto;
            width: 82px;
            height: 82px;
            max-width: none;
            object-fit: contain;
            object-position: center;
            filter: drop-shadow(0 2px 3px rgba(0, 0, 0, .15));
        }

        .visual-brand-copy {
            display: flex;
            align-items: center;
            min-width: 0;
            margin-left: -8px;
            white-space: nowrap;
        }

        .visual-brand-copy span {
            display: block;
            color: var(--ilyas-gold);
            font-size: clamp(20px, 1.8vw, 28px);
            font-weight: 800;
            line-height: 1.05;
            letter-spacing: -.7px;
            white-space: nowrap;
        }

        @media (max-width: 1200px) and (min-width: 861px) {
            .visual-brand {
                top: 24px;
                left: 5%;
            }

            .visual-brand-mark {
                flex-basis: 52px;
                width: 52px;
                height: 54px;
            }

            .visual-brand-logo {
                width: 76px;
                height: 76px;
            }

            .visual-brand-copy {
                margin-left: -7px;
            }

            .visual-brand-copy span {
                font-size: clamp(18px, 2.1vw, 26px);
            }
        }

        @media (max-width: 860px) {
            .visual-brand {
                top: 15px;
                left: 22px;
            }

            .visual-brand-mark {
                flex-basis: 46px;
                width: 46px;
                height: 48px;
            }

            .visual-brand-logo {
                width: 68px;
                height: 68px;
            }

            .visual-brand-copy {
                margin-left: -6px;
            }

            .visual-brand-copy span {
                font-size: 19px;
            }
        }

        @media (max-width: 520px) {
            .visual-brand {
                top: 12px;
                left: 16px;
            }

            .visual-brand-mark {
                flex-basis: 40px;
                width: 40px;
                height: 42px;
            }

            .visual-brand-logo {
                width: 60px;
                height: 60px;
            }

            .visual-brand-copy {
                margin-left: -5px;
            }

            .visual-brand-copy span {
                font-size: 16px;
                letter-spacing: -.4px;
            }
        }
    </style>
</head>

<body class="login-page">
    <main class="login-shell" aria-label="Login Portal Akademik Ilyas Institut">
        <section class="login-visual" aria-label="Gedung Ilyas Institut">
            <img class="login-visual-image" src="{{ asset('gedunghijau.jpeg') }}" alt="Gedung Ilyas Institut"
                fetchpriority="high">

            <div class="visual-brand" aria-label="Yayasan Hida Indonesia Ilyas Institut">
                <span class="visual-brand-mark">
                    <img class="visual-brand-logo" src="{{ asset('images/newlogo.png') }}" alt="Logo Ilyas Institut"
                        fetchpriority="high">
                </span>
                <div class="visual-brand-copy">
                    <span>ILYAS INSTITUT</span>
                </div>
            </div>

            <div class="visual-content">
                <h1>SIAKAD<br><span>Sistem Informasi Akademik.</span></h1>
                <div class="visual-rule" aria-hidden="true"></div>
            </div>
        </section>

        <section class="login-panel" aria-labelledby="login-title">
            <div class="login-brand">
                <img class="login-logo" src="{{ asset('images/logo-ilyas-institut.png') }}" alt="Logo Ilyas Institut"
                    fetchpriority="high">
            </div>
            <header class="login-heading">
                <h2 id="login-title">LOGIN SIAKAD</h2>
            </header>

            @if (session('status'))
                <div class="login-alert" role="status">{{ session('status') }}</div>
            @endif

            <form method="POST" action="{{ route('login.store') }}" class="login-form">
                @csrf

                <div class="login-field">
                    <label for="login">Username atau email</label>
                    <div class="login-input-wrap">
                        <svg class="login-input-icon" viewBox="0 0 24 24" fill="none" aria-hidden="true">
                            <rect x="3.5" y="5" width="17" height="14" rx="3" stroke="currentColor"
                                stroke-width="1.7" />
                            <path d="m5 7 7 5.5L19 7" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"
                                stroke-linejoin="round" />
                        </svg>
                        <input class="login-input" type="text" id="login" name="login"
                            value="{{ is_string(old('login')) ? old('login') : '' }}"
                            placeholder="Masukkan username atau email" maxlength="190" autocomplete="username"
                            autocapitalize="none" spellcheck="false" required autofocus
                            @error('login')
                                aria-invalid="true"
                                aria-describedby="login-error"
                            @enderror>
                    </div>
                    @error('login')
                        <p class="login-error" id="login-error" role="alert">{{ $message }}</p>
                    @enderror
                </div>

                <div class="login-field">
                    <label for="password">Kata sandi</label>
                    <div class="login-input-wrap">
                        <svg class="login-input-icon" viewBox="0 0 24 24" fill="none" aria-hidden="true">
                            <rect x="4.5" y="10" width="15" height="11" rx="2.5" stroke="currentColor"
                                stroke-width="1.7" />
                            <path d="M8 10V7a4 4 0 0 1 8 0v3" stroke="currentColor" stroke-width="1.7"
                                stroke-linecap="round" />
                            <path d="M12 14.5v2" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" />
                        </svg>
                        <input class="login-input login-input-password" type="password" id="password"
                            name="password" placeholder="Masukkan kata sandi" maxlength="72"
                            autocomplete="current-password" required
                            @error('password')
                                aria-invalid="true"
                                aria-describedby="password-error"
                            @enderror>
                        <button class="password-toggle" type="button" id="toggle-password"
                            aria-label="Tampilkan kata sandi" aria-pressed="false">
                            <svg id="password-eye-icon" viewBox="0 0 24 24" fill="none" aria-hidden="true">
                                <path d="M2.5 12s3.3-6 9.5-6 9.5 6 9.5 6-3.3 6-9.5 6-9.5-6-9.5-6Z"
                                    stroke="currentColor" stroke-width="1.7" stroke-linejoin="round" />
                                <circle cx="12" cy="12" r="2.7" stroke="currentColor"
                                    stroke-width="1.7" />
                            </svg>
                        </button>
                    </div>
                    @error('password')
                        <p class="login-error" id="password-error" role="alert">{{ $message }}</p>
                    @enderror
                </div>

                <div class="login-options">
                    <label class="login-check" for="remember">
                        <input type="checkbox" id="remember" name="remember" value="1"
                            @checked(old('remember'))>
                        <span>Ingat saya di perangkat ini</span>
                    </label>
                </div>

                <div class="login-field">
                    <label class="block mb-2">Verifikasi keamanan</label>
                    <div class="cf-turnstile" data-sitekey="{{ config('services.turnstile.site_key') }}"
                        data-theme="light" data-response-field-name="turnstile_token"></div>
                    @error('turnstile_token')
                        <p class="login-error" role="alert">{{ $message }}</p>
                    @enderror
                </div>

                <button type="submit" class="login-submit">
                    <span>Masuk ke Portal</span>
                    <svg viewBox="0 0 24 24" fill="none" aria-hidden="true">
                        <path d="M4.5 12h14m-5.5-5.5L18.5 12 13 17.5" stroke="currentColor" stroke-width="1.9"
                            stroke-linecap="round" stroke-linejoin="round" />
                    </svg>
                </button>
            </form>

            <p class="login-help">
                Pastikan akun Anda aktif. Hubungi administrator akademik jika mengalami kendala saat masuk.
            </p>

            <footer class="login-footer">
                © {{ date('Y') }} Ilyas Institut. Portal akademik untuk pengguna terdaftar.
            </footer>
        </section>
    </main>

    <script>
        (() => {
            const passwordInput = document.getElementById('password');
            const toggleButton = document.getElementById('toggle-password');
            const eyeIcon = document.getElementById('password-eye-icon');

            if (!passwordInput || !toggleButton || !eyeIcon) return;

            toggleButton.addEventListener('click', () => {
                const showPassword = passwordInput.type === 'password';
                passwordInput.type = showPassword ? 'text' : 'password';
                toggleButton.setAttribute('aria-pressed', String(showPassword));
                toggleButton.setAttribute(
                    'aria-label',
                    showPassword ? 'Sembunyikan kata sandi' : 'Tampilkan kata sandi'
                );

                eyeIcon.innerHTML = showPassword ?
                    '<path d="M3 3l18 18M10.6 10.7a2 2 0 0 0 2.7 2.7" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/><path d="M9.9 5.2A10.7 10.7 0 0 1 12 5c6.2 0 9.5 7 9.5 7a15 15 0 0 1-3 3.8M6.2 6.3C3.8 8 2.5 12 2.5 12s3.3 7 9.5 7c1.3 0 2.5-.3 3.5-.8" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"/>' :
                    '<path d="M2.5 12s3.3-6 9.5-6 9.5 6 9.5 6-3.3 6-9.5 6-9.5-6-9.5-6Z" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/><circle cx="12" cy="12" r="2.7" stroke="currentColor" stroke-width="1.7"/>';
            });
        })();
    </script>
</body>

</html>
