<?php

namespace App\Http\Controllers;

use App\Models\FinalProject;
use Exception;
use Illuminate\Http\Request;
use Sastrawi\Dictionary\ArrayDictionary;
use Sastrawi\StopWordRemover\StopWordRemover;
use Sastrawi\StopWordRemover\StopWordRemoverFactory;

class SimilarityController extends Controller
{
    //

    public function index(){

        $kalimat_1 = $this->tokenSastrawi("@Pengembangan Aplikasi23 Manajemen Proyek Berbasis Web Menggunakan Metode Scrum");
        return  response()->json(["kata"=>$kalimat_1]);
    }

    // public function index(Request $request)
    // {
    //     try {

    //         $this->validate($request,[
    //             'judul' => 'required|string|max:255',
    //         ]);    

    //         $finalProjects = FinalProject::all();
    //         $judulUsulan = $request->judul;
    //         $bestSim = 0;
    //         $bestMatch = "";

    //         foreach ($finalProjects as $ta) {
    //             $sim = $this->cosineSimilarity($judulUsulan, $ta->judul);
    //             if ($sim > $bestSim) {
    //                 $bestSim = $sim;
    //                 $bestMatch = $ta->judul;
    //             }
    //         }
    //         $common = $this->commonWords($judulUsulan, $bestMatch);
    //         $similarList = [
    //             'judul_usulan' => $judulUsulan,
    //             'judul_db' => $bestMatch,
    //             'kata_sama' => implode(", ", $common),
    //             'similarity' => round($bestSim * 100, 2)
    //         ];

    //         if ($bestSim >= 0.8) {
    //             $similarList['level'] = 'Sangat Tinggi';
    //         } elseif ($bestSim >= 0.6) {
    //             $similarList['level'] = 'Tinggi';
    //         } elseif ($bestSim >= 0.4) {
    //             $similarList['level'] = 'Sedang';
    //         } elseif ($bestSim >= 0.2) {
    //             $similarList['level'] = 'Rendah';
    //         } else {
    //             $similarList['level'] = 'Sangat Rendah';
    //         }

    //         echo json_encode([
    //             'status' => true,
    //             'message' => "Berhasil menghitung similarity",
    //             'similarity' => $similarList
    //         ]);
    //     } catch (Exception $e) {
    //         return json_encode([
    //             'status' => false,
    //             'message' => $e->getMessage(),
    //         ]);
    //     }
    // }

    // Tujuan: Melakukan empat proses pengolahan teks:
    // 1. Case Folding: mengubah huruf menjadi lowercase.
    // 2. Cleaning: membersihkan karakter khusus.
    // 3. Stopword Removal: menghilangkan kata yang ditentukan sebagai stopword.
    // 4. Tokenization: memecah teks menjadi kata-kata (token) yang terpisah.
    function tokenize($text)
    {
        // 1. Case Folding: mengubah huruf menjadi lowercas
        $text = strtolower($text);
        // 2. Cleaning: membersihkan karakter khusus (@, #, !, dll) dan angka
        $text = preg_replace('/[^a-z\s]/', ' ', $text);
        $text = preg_replace('/\s+/', ' ', trim($text));

        // daftar stopwords umum
        $stopwords = [
            'sistem',
            'informasi',
            'aplikasi',
            'rancang',
            'bangun',
            'penggunaan',
            'implementasi',
            'berbasis',
            'untuk',
            'dengan',
            'dan',
            'pada',
            'yang',
            'studi',
            'kasus',
            'metode',
            'algoritma',
            'analisis',
            'perancangan',
            'model',
            'data',
            'menggunakan',
            'deteksi'
        ];

        //4. Tokenization: memecah teks menjadi kata-kata (token) yang terpisah
        $filtered = [];
        foreach ($words as $w) {
            if (!in_array($w, $stopwords)) {
                $filtered[] = $w;
            }
        }
        return $filtered;
    }

    function tokenSastrawi($text){

        // 1. Case Folding
        $text = strtolower($text);

        // 2. Hapus semua angka
        $text = preg_replace('/[0-9]+/', '', $text);

        // 3. Hapus karakter khusus
        $text = preg_replace('/[^a-z\s]/', ' ', $text);

        // 4. Rapikan spasi
        $text = preg_replace('/\s+/', ' ', trim($text));
        
        $factory = new StopWordRemoverFactory();

        // Stopword bawaan
        $stopwords = $factory->getStopWords();

        // daftar stopwords umum        
        $customStopwords = [
            'sistem',
            'informasi',
            'aplikasi',
            'rancang',
            'bangun',
            'penggunaan',
            'implementasi',
            'berbasis',
            'untuk',
            'dengan',
            'dan',
            'pada',
            'yang',
            'studi',
            'kasus',
            'metode',
            'algoritma',
            'analisis',
            'perancangan',
            'model',
            'data',
            'menggunakan',
            'deteksi'
        ];

        // Gabungkan stopword
        $allStopwords = array_merge(
            $stopwords,
            $customStopwords
        );

        // Buat dictionary
        $dictionary = new ArrayDictionary($allStopwords);

        // Buat remover
        $stopwordRemover = new StopWordRemover($dictionary);

        

        // Stopword removal
        $hasil = $stopwordRemover->remove($text);

        return array_values(
            array_filter(explode(' ', trim($hasil)))
        );

    }

    // Term Frequency (TF)
    // Menghitung frekuensi kemunculan setiap kata dan melakukan normalisasi berdasarkan jumlah kata.
    function buildTf($words)
    {
        $tf = [];
        $count = count($words);
        foreach ($words as $w) {
            if (!isset($tf[$w])) $tf[$w] = 0;
            $tf[$w]++;
        }
        // normalisasi
        foreach ($tf as $w => $c) {
            $tf[$w] = $c / $count;
        }
        return $tf;
    }

    // Cosine Similarity
    // Menghitung tingkat kemiripan dua judul menggunakan representasi vektor kata
    // Tahapan di dalam fungsi:
    // 1. Memanggil preprocessing.
    // 2. Menghitung TF masing-masing judul.
    // 3. Menggabungkan seluruh kata unik.
    // 4. Membentuk vektor.
    // 5. Menghitung dot product.
    // 6. Menghitung magnitude.
    // 7. Menghasilkan nilai Cosine Similarity.
    function cosineSimilarity($str1, $str2)
    {
        $words1 = $this->tokenSastrawi($str1);
        $words2 = $this->tokenSastrawi($str2);

        $tf1 = $this->buildTf($words1);
        $tf2 = $this->buildTf($words2);

        $allWords = array_unique(array_merge(array_keys($tf1), array_keys($tf2)));

        $vec1 = [];
        $vec2 = [];

        foreach ($allWords as $w) {
            $vec1[] = isset($tf1[$w]) ? $tf1[$w] : 0;
            $vec2[] = isset($tf2[$w]) ? $tf2[$w] : 0;
        }

        $dotProduct = 0;
        $mag1 = 0;
        $mag2 = 0;
        for ($i = 0; $i < count($vec1); $i++) {
            $dotProduct += $vec1[$i] * $vec2[$i];
            $mag1 += pow($vec1[$i], 2);
            $mag2 += pow($vec2[$i], 2);
        }

        if ($mag1 == 0 || $mag2 == 0) return 0;

        return $dotProduct / (sqrt($mag1) * sqrt($mag2));
    }

    // pencarian kata yang sama
    // Menampilkan kata-kata yang sama antara judul usulan dan judul database setelah preprocessing.
    function commonWords($str1, $str2)
    {
        $words1 = $this->tokenSastrawi($str1);
        $words2 = $this->tokenSastrawi($str2);
        return array_values(array_intersect($words1, $words2));
    }
}
