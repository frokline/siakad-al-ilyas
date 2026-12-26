<?php

namespace App\Support;

use App\Rules\TautanPertemuanAman;

final class TautanTeks
{
    private const POLA = '~https://[^\s<>"\']+~iu';

    /**
     * Memisahkan teks pesan menjadi teks biasa dan tautan HTTPS.
     *
     * @return array<int, array{jenis: 'teks'|'tautan', nilai: string}>
     */
    public static function pecah(?string $teks): array
    {
        if ($teks === null || $teks === '') {
            return [];
        }

        $jumlah = preg_match_all(
            self::POLA,
            $teks,
            $cocok,
            PREG_OFFSET_CAPTURE
        );

        if (! $jumlah) {
            return [['jenis' => 'teks', 'nilai' => $teks]];
        }

        $hasil = [];
        $posisi = 0;

        foreach ($cocok[0] as [$kandidat, $offset]) {
            if ($offset > $posisi) {
                $hasil[] = [
                    'jenis' => 'teks',
                    'nilai' => substr($teks, $posisi, $offset - $posisi),
                ];
            }

            $url = self::rapikan($kandidat);

            if ($url !== '' && TautanPertemuanAman::sesuai($url)) {
                $hasil[] = [
                    'jenis' => 'tautan',
                    'nilai' => $url,
                ];

                $sisa = substr($kandidat, strlen($url));

                if ($sisa !== '') {
                    $hasil[] = [
                        'jenis' => 'teks',
                        'nilai' => $sisa,
                    ];
                }
            } else {
                $hasil[] = [
                    'jenis' => 'teks',
                    'nilai' => $kandidat,
                ];
            }

            $posisi = $offset + strlen($kandidat);
        }

        if ($posisi < strlen($teks)) {
            $hasil[] = [
                'jenis' => 'teks',
                'nilai' => substr($teks, $posisi),
            ];
        }

        return self::gabungkanTeks($hasil);
    }

    /**
     * Menyatukan potongan teks yang bersebelahan agar tidak terpecah sia-sia.
     *
     * @param array<int, array{jenis: 'teks'|'tautan', nilai: string}> $segmen
     * @return array<int, array{jenis: 'teks'|'tautan', nilai: string}>
     */
    private static function gabungkanTeks(array $segmen): array
    {
        $hasil = [];

        foreach ($segmen as $potongan) {
            $terakhir = count($hasil) - 1;

            if (
                $terakhir >= 0
                && $potongan['jenis'] === 'teks'
                && $hasil[$terakhir]['jenis'] === 'teks'
            ) {
                $hasil[$terakhir]['nilai'] .= $potongan['nilai'];

                continue;
            }

            $hasil[] = $potongan;
        }

        return $hasil;
    }

    /**
     * Membuang tanda baca dan kurung penutup yang menempel di akhir URL.
     */
    private static function rapikan(string $url): string
    {
        while ($url !== '' && str_contains('.,!?;:', substr($url, -1))) {
            $url = substr($url, 0, -1);
        }

        foreach ([')' => '(', ']' => '[', '}' => '{'] as $penutup => $pembuka) {
            while (
                str_ends_with($url, $penutup)
                && substr_count($url, $penutup) > substr_count($url, $pembuka)
            ) {
                $url = substr($url, 0, -1);
            }
        }

        return $url;
    }
}
