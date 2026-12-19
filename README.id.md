# claude-fix-kit (Panduan Bahasa Indonesia)

Paket lengkap siap upload ke GitHub berisi **`CLAUDE.md`**, **11 Skill on-demand**, **8 slash command**, **rules modular**, **`.claude/settings.json`**, **`.claudeignore`**, dan **script penghemat token + audit** untuk mengatasi hampir semua kekurangan umum Claude / Claude Code.

> **Kenapa isi `CLAUDE.md` dan `SKILL.md` ditulis pakai bahasa Inggris singkat?**
> Supaya lebih hemat token per turn (kalimat instruksi Inggris padat umumnya lebih irit token dan sangat konsisten dipahami model), sedangkan panduan ini ditulis lengkap dalam Bahasa Indonesia.

## Prinsip Utama: Hemat Token Beneran (Bukan Gimmick)

Banyak repo "CLAUDE.md lengkap" malah bikin boros karena menjejali 4.000–10.000 token di *setiap* chat. Repo ini pakai sistem **progressive disclosure**:

1. **`CLAUDE.md` inti super ramping** — aktif terus, isinya padat tanpa basa-basi.
2. **11 Skill di `.claude/skills/`** — cuma dimuat *saat dibutuhkan* sesuai konteks. File detail tambahan ditaruh di subfolder `references/`.
3. **Blokir file sampah token** — `.claudeignore` dan `.claude/settings.json` mencegah Claude ikut membaca `node_modules/`, `build/`, `.gradle/`, lockfile, binary, dan `.env`.
4. **Script nyata (`scripts/`)** — potong log error panjang (`trim-log.sh`), cek estimasi beban token (`token-estimate.py`), installer aman lintas OS (Linux/macOS/WSL/Termux).

## Daftar Kekurangan Claude yang Diperbaiki

- **Boros token & baca file gede utuh** -> wajib grep/search dulu + baca range baris + `token-optimizer`
- **Jawaban bertele-tele & ngulang kode** -> protokol tanpa basa-basi + command `/lite`
- **Halusinasi API, flag, path, versi library** -> wajib cek file/manifest asli dulu + label `UNVERIFIED`
- **Asal setuju / penjilat (sycophancy)** -> cek logika/premise mandiri + `anti-sycophancy-reviewer`
- **Over-engineering & melebar ke file lain** -> aturan YAGNI + diff seminimal mungkin
- **Looping / nebak-nebak bug berulang kali** -> urutan root-cause + **aturan STOP setelah 2x gagal** + `/fix`
- **Klaim "udah fix!" padahal belum dites** -> gate verifikasi jujur (`PASS` / `FAIL` / `NOT TESTED`)
- **Ngerusak kode/caller lain** -> cek semua caller pakai `rg` sebelum ubah fungsi/API + `/refactor`
- **Lupa konteks di sesi panjang** -> checkpoint `HANDOFF.md` ringkas sebelum `/clear` atau `/compact`
- **Ninggalin `TODO`, kode kepotong, atau `catch {}` kosong** -> aturan zero-stub & fail loudly
- **Celah keamanan & bocor secret** -> block `.env`/key + checklist OWASP + `/audit`
- **Eksekusi perintah berbahaya tanpa izin** -> wajib konfirmasi dulu (`rm -rf`, `push --force`, `reset --hard`, drop DB)
- **Log error ratusan baris bikin penuh konteks** -> `scripts/trim-log.sh`

## Pilih Varian `CLAUDE.md`

- `CLAUDE.md` (**default**) — seimbang: semua fix aktif, tetap ramping.
- `CLAUDE.strict.md` (**mode irit ekstrem**) — paling pendek buat hemat kuota maksimal.
- `CLAUDE.team.md` (**tim / multi-dev**) — tambahan aturan PR kecil, breaking change, dan migrasi aman.

## Beban Token Aktual (Estimasi `scripts/token-estimate.py`)

| Komponen | Baris | Est. Token | Kapan Dimuat |
|---|---:|---:|---|
| `CLAUDE.md` (default) | 67 | ~1.241 | Selalu aktif |
| `CLAUDE.strict.md` (irit ekstrem) | 26 | ~352 | Selalu aktif (opsi `--strict`) |
| `CLAUDE.team.md` (varian tim) | 39 | ~564 | Selalu aktif (opsi `--team`) |
| Indeks 11 Skill (`name` + `description`) | — | ~359 | Selalu aktif (ringkas) |
| `.claude/rules/*.md` (3 file modular) | 31 | ~504 | **Opsional** (`--with-rules` / `--rules-only`, default tidak dipasang agar tidak dobel dengan `CLAUDE.md`) |
| Isi 11 Skill (`SKILL.md`) | 279 | ~3.882 total | **On-demand saja** (per skill: ~244–522 token) |

*Angka merupakan estimasi heuristik (~4 karakter/token), bukan output tokenizer resmi.*

## Cara Pakai

### 1. Upload ke GitHub
Extract `.zip` ini -> buat repo baru di GitHub (misal `claude-fix-kit`) -> upload semua isinya (atau `git init && git add . && git commit -m "init" && git push`).
Rekomendasi deskripsi & topics ada di `templates/GITHUB-TOPICS.txt`.

### 2. Pasang ke Project
```bash
chmod +x scripts/*.sh
# Cek dulu tanpa ubah file:
./scripts/install.sh --project /path/project --dry-run

# Pasang versi default:
./scripts/install.sh --project /path/project

# Pasang versi strict (paling hemat token):
./scripts/install.sh --project /path/project --strict --force

# Jika sudah punya CLAUDE.md sendiri dan mau tambah rules modular saja:
./scripts/install.sh --project /path/project --rules-only
```

### 3. Pasang Global (`~/.claude/`)
```bash
./scripts/install.sh --global
```
Kalau sudah ada file dengan nama sama, installer otomatis skip biar aman. Kalau mau timpa pakai `--force` (otomatis dibikinin backup `.bak.<timestamp>`).

### 4. Cek Beban Token Repo Ini / Project Kamu
```bash
python3 scripts/token-estimate.py .
```

### 5. Pangkas Log Error Sebelum Dikirim ke Claude
```bash
npm test 2>&1 | ./scripts/trim-log.sh
./scripts/trim-log.sh error.log 60
```

### 6. Bungkus 1 Skill Jadi `.zip` Terpisah
```bash
./scripts/pack-skill.sh token-optimizer
# atau semua sekaligus:
./scripts/pack-skill.sh --all
```

## Tips Biar Tambah Hemat Kuota & Akurat

- Ambil potongan relevan dari `templates/STACK-ADDONS.md` sesuai bahasa project kamu (JS/TS, Python, Java/Gradle, Android/Termux, Go, Rust) — jangan tempel semua.
- Kalau chat sudah panjang atau mulai ngelantur, jalankan `/handoff`, lalu `/clear`, lalu mulai sesi baru dengan: `Read HANDOFF.md and continue from Next Step.`
- Gunakan `/lite` pas lagi kejar-kejaran kuota atau cuma butuh fix cepat.
