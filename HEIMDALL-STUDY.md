# Studi heimdall-rs untuk decompiler generik

Konteks yang mengikat: tujuan devm adalah mendecompile bytecode smart
contract **apa pun** menjadi rekonstruksi yang menyerupai source code
aslinya. Morpho hanya satu benchmark di antara banyak; setiap
kesimpulan dan rencana di dokumen ini generik dan harus terukur lintas
kontrak. Bahan: clone heimdall-rs (MIT) commit `194ca72` di
`/tmp/heimdall-rs`, dibaca source-nya; decompiler kita di workspace ini;
benchmark Morpho, stBNB, WBNB, WeirdMachine.

## 1. Pipeline heimdall, bytecode ke source

Satu paragraf: heimdall menemukan selector dengan memindai `PUSH4` di
disassembly dan memvalidasi tiap kandidat dengan mengeksekusi VM
sembari calldata berisi selector itu saja, mencari `JUMPI` dispatcher
yang kondisinya memuat selector tersebut; nama signature di-resolve
dari database OpenChain (opsional, bisa dimatikan). Untuk tiap selector
ia menjalankan "symbolic execution" yang sebenarnya **concrete
execution di atas placeholder values**: setiap stack value adalah
pasangan (nilai concrete, expression tree provenance), calldata hanya
4 byte selector sehingga semua argumen terbaca 0, `SLOAD` slot tak
dikenal terbaca 0, external call selalu sukses. Di tiap `JUMPI` VM
di-clone dan kedua sisi dieksplorasi tanpa path condition, tanpa
feasibility check, tanpa path merging — hasilnya trace tree per fungsi,
dibatasi timeout per fungsi (default 10 detik) dan loop heuristics
yang membuang path utuh. Analyzer heuristics (event, solidity,
argument, modifier, extcall) berjalan atas tiap state trace dan hanya
opcode side-effect yang menjadi statement; komputasi murni muncul lewat
provenance tree saat dikonsumsi side-effect atau kondisi branch.
Statement-statement itu adalah IR ter-tipe (`Expr`/`Statement`/
`StoragePath`), lalu pipeline postprocessor atas IR — storage
inference, getter detection, bitwise/arithmetic simplify, memory,
storage, transient, variable substitution, type cleanup, return
normalization, inline single-use, dead variable elimination, control
flow structuring — dan terakhir source emission sebagai satu contract
Solidity dengan deklarasi storage, event/error, dan fungsi publik.

Detail yang menentukan perilaku:

- **Selector discovery** (`crates/vm/src/ext/selectors.rs`,
  `find_function_selectors` + `resolve_entry_point`): semua `PUSH4`
  adalah kandidat selector; validasi eksekusi mencari `JUMPI` yang
  kondisi solidified-nya mengandung string selector, `msg.data[0]`, dan
  `==`, serta concretely taken. Selector yang tidak muncul sebagai
  `PUSH4` literal hilang; Vyper/Huff dispatcher tidak didukung (TODO
  eksplisit). Bila ada selector, fallback/receive tidak pernah
  dianalisis terpisah; bila tidak ada, seluruh bytecode jadi satu
  fungsi fallback.
- **Executor** (`crates/vm/src/ext/exec/mod.rs`, `recursive_map`):
  berjalan linear sampai `JUMPI` atau exit, clone VM, force clone ke
  sisi yang tidak diambil concrete, rekursi kedua sisi berurutan.
  `handled_jumps` dibagi ke seluruh subtree sehingga sibling yang
  dieksplorasi belakangan bisa terpotong karena continuation-nya sudah
  dilihat sibling pertama — deduplication yang order-dependent, dan
  banyak kompensasi analyzer lahir dari sini.
- **Model nilai** (`crates/vm/src/core/stack.rs`, `opcodes/wrapped.rs`):
  `StackFrame { value: U256, operation: WrappedOpcode }`, operand
  adalah `Raw(U256)` atau `Opcode(Arc<WrappedOpcode>)`. Provenance
  melekat pada nilai sejak definisi; `DUP`/`SWAP` mempertahankan frame;
  operasi dua `PUSH` di-constant-fold. Memory adalah `Vec<u8>` concrete
  tanpa provenance (feature `experimental` untuk byte provenance tidak
  aktif di crate decompile); storage `HashMap` kosong di awal dan
  **tidak di-reset antar selector**, jadi `SSTORE` selector sebelumnya
  mengontaminasi nilai concrete `SLOAD` berikutnya. Placeholder:
  block-info/balance stub 1, `EXTCODEHASH`/`BLOCKHASH` 0, call selalu
  1 dan tidak menulis returndata, `CREATE` alamat konstanta, `SHA3`
  keccak sungguhan atas memory concrete.
- **Batas**: timeout membuang subtree tanpa penanda; loop heuristics
  (`crates/vm/src/ext/exec/util.rs`) — stack > 320, provenance depth
  > 16, pola stack historis, dan sejenisnya — membuang path utuh,
  bukan meng-summary. `JUMP` biasa tidak di-branch; internal
  call/return mengikuti target concrete di stack, jadi internal
  function ter-inline secara konstruksi.
- **IR** (`crates/decompile/src/core/ir.rs`): `Expr` dengan varian
  `Binary` (17 operator), `Index`, `Slice`, `Member`,
  `Keccak{offset,size,preimage}`, `StorageAccess(StoragePath)`,
  `Cast`, `Call`, dan `Raw(String)` sebagai escape hatch.
  `StoragePath` adalah representasi semantik layout: `Slot`,
  `Mapping{parent,key}`, `DynamicArray{parent,index}`,
  `Field{parent,offset}`, `PackedField{parent,bit_offset,bit_width}`.
  `Statement` punya `Require`, `Emit`, `ExternalCall`, `IfElse` hasil
  structuring — dan **tidak punya varian loop, internal call, atau
  switch**. `SolidityType::Unknown` dirender `bytes32`.
- **Urutan postprocessor** (`core/postprocess.rs`,
  `PostprocessOrchestrator::postprocess`): storage inference per
  statement dulu; getter detection; statement passes pass-major
  (bitwise → arithmetic → memory → storage → transient → variable →
  type cleanup); function passes (normalize typed returns → inline
  single-use → eliminate dead → structure control flow); render.
  State storage dibagi antar fungsi sehingga nama/tipe root konsisten
  se-kontrak; state memory/variable reset per fungsi.
- **Emission** (`core/out/source.rs`): header tetap, konstanta,
  deklarasi storage terurut dengan komentar slot dan `public` bila
  getter unik collapsible, event/error, fungsi `public` + mutability +
  satu `returns`, NatSpec selector/signature. Kurung tutup yang kurang
  ditambahkan paksa; substitusi nama event/error/getter memakai
  `String::replace` atas seluruh source. LLM postprocess opsional
  mengganti source utuh bila diaktifkan, bukan default.

## 2. Mekanisme rekonstruksi per aspek

**Argumen dan tipe fungsi.** `argument_heuristic`
(`utils/heuristics/arguments.rs`): tiap `CALLDATALOAD` mendaftarkan
argumen indeks `(offset-4)/32`; mask `AND`/`OR` di atasnya memberi
lebar bit, dan kandidat tipe terurut dihasilkan (1 byte →
bool/uint8/bytes1/int8; 15–20 byte → address dulu; selain itu uintN).
Header memakai kandidat pertama. Menyerupai source karena compiler
memang mengeluarkan mask cleanup untuk tipe sempit dan membaca argumen
per word. Bila signature ter-resolve lolos `match_parameters`
(`core/resolve.rs`), nama dan tipe input diambil dari signature; return
type tidak pernah dari signature, melainkan ditebak dari opcode nilai
`RETURN` pertama. Argumen dinamis (array/string/tuple) runtuh menjadi
`argN` datar — tidak ada rekonstruksi ABI decoder.

**Variabel dan provenance.** Ini jantungnya. Karena tiap nilai membawa
expression tree-nya, dataflow compiler terbaca persis; statement hanya
lahir di side-effect, jadi temporaries compiler tidak pernah menjadi
baris. `memory_postprocessor` menamai `memory[offset]` menjadi `var_a`,
`var_b`, … stabil per offset; `variable_postprocessor` mensubstitusi
subtree yang identik dengan assignment sebelumnya;
`inline_single_use_variables` dan `eliminate_dead_variables` menghapus
sisa temporaries; `Expr::simplify` membuang identitas dan mengubah
mask menjadi cast. Kombinasi ini yang membuat output terlihat seperti
source: bukan karena strukturnya ditebak, tapi karena nilai tidak
pernah kehilangan asal-usulnya.

**Storage, mapping, struct.** `storage_inference_postprocessor`
mencatat nilai simbolik di offset memory konstan dari `MSTORE`, dan
`KeccakSnapshot` yang ditangkap tepat saat `SHA3` dieksekusi di-resolve
preimage-nya (offset/size literal, size kelipatan 32 ≤ 512, semua word
tersedia). Preimage `[key, root]` menjadi `Mapping`, `[root]` menjadi
`DynamicArray`, `keccak(key,root)+offset` menjadi `Field` struct,
rekursi root menangani nested mapping, cast sempit atau shift atas
`SLOAD` menjadi `PackedField`. `storage_postprocessor` menamai root
`store_a`/`storage_map_a` konsisten antar fungsi dan menyimpulkan tipe
deklarasi dari key dan nilai yang ditulis. Menyerupai source karena
layout Solidity memang persis `keccak256(key . slot)`. Batasnya:
`Field` dirender `.field_N` bertipe placeholder `bytes32` — struct
synthesis disebut komentar kode sebagai pass berikutnya yang tidak ada;
packed write tidak didekomposisi; `.length` array tidak disintesis.

**Memory dan ABI encode/decode.** Word `MSTORE` pada offset kelipatan
32 dalam range concrete diambil untuk `RETURN`/`LOG`/external call
(`get_memory_range`, cap 2048). Encode yang compiler lakukan lewat loop
tampil sebagai deretan assignment; return banyak word menjadi
`abi.encodePacked(...)`. Tidak ada `abi.decode` returndata karena call
tidak menulis returndata ke memory.

**External call.** `extcall_heuristic`: calldata call dibaca sebagai hex
concrete dari memory dan di-decode untuk nama fungsi ter-resolve;
argumen adalah placeholder word memory yang kemudian menjadi `var_*`;
gas 2300 atau calldata kosong dianggap `.transfer(value)`; render
`(bool success, bytes memory ret0) = address(x).foo{...}(args)`.
Precompile hanya ecrecover/sha256/ripemd160. Hasil call dalam
provenance adalah identifier `success`; returndata tidak dimodelkan.

**Event, error, revert.** Event: topic[1..] sebagai ekspresi plus word
data memory; nama `Event_<8 hex>` diganti nama ter-resolve; deklarasi
tanpa input bila tak ter-resolve walau emit berargumen; `indexed`
default false kecuali dicocokkan log on-chain. Revert: `Error(string)`
di-decode dari memory concrete menjadi string literal — inilah kenapa
pesan revert mereka pulih; `Panic(uint256)` statement-nya **dibuang**;
custom error menjadi `CustomError_<selector>()` tanpa argumen.

**Control flow.** `structure_control_flow` menest marker branch flat
menjadi `IfElse`, meng-hoist common tail kedua branch, menggabungkan
nested if tanpa else menjadi `a && b`, dan mengubah branch tunggal
berisi revert menjadi `require(negasi, reason)` — guard compiler tampil
sebagai `require` source-level. Guard non-payable dan ABI bounds check
kanonik dihapus. **Loop tidak direkonstruksi**: tidak ada statement
loop; iterasi di-unroll executor sampai heuristic memotong path.

**Internal function dan modifier.** Tidak direkonstruksi: `JUMP`
internal dieksekusi inline dalam trace, body diduplikasi per path dan
selector, modifier tampil sebagai guard inline. `modifier_heuristic`
hanya menyimpulkan pure/view/payable dari tabel opcode; default awal
semuanya true, jadi fungsi yang path-nya terpotong sebelum opcode
state-changing salah dilabeli view/pure.

**Getter, konstanta, nama.** Fungsi view yang langsung me-return
storage access, atau pola decoder string/bytes, ditandai calon getter;
bila unik dan tipe cocok, fungsi dihapus dan variabel menjadi
`public <nama>`. Fungsi pure tanpa argumen menjadi `public constant`
dengan nilai concrete. Nama lain generik (`argN`, `var_a`, `store_a`,
`field_N`); literal hex, `U256::MAX` menjadi `type(uint256).max`,
compound assignment bila pola cocok.

## 3. Empiris: heimdall melawan kita di empat benchmark

Heimdall v0.9.2 dibangun release (749 detik; profile LTO dimatikan
karena RAM, target di `/var/tmp` karena `/tmp` tmpfs 512M penuh).
Resolving OpenChain tidak terjangkau dari VM ini (WBNB 67,9 detik,
gagal total), jadi semua run `--skip-resolving --include-sol`; nama
`Unresolved_<selector>` di sisi heimdall adalah artefak jaringan, bukan
kelemahan rekonstruksi — kamus lokal kita menang nama karena itu.
Runtime decompile cepat: 1,1–4,8 detik per kontrak, tanpa timeout.

Metrik heimdall / kita:

| Kontrak | Baris | Fungsi | unknown | goto/label | mload | storage_ / storage[ | keccak | call bernama/raw | require berpesan/total |
|---|---|---|---|---|---|---|---|---|---|
| Morpho | 655/921 | 24/45 | 0/36 | 0/21 | 0/19 | 41/99, 0/50 | 9/34 | 3/12, 0/14 | 0/119 vs 0/63 |
| stBNB | 864/2721 | 23/75 | 0/185 | 0/85 | 0/83 | 148/288, 0/37 | 0/13 | 49/27, 0/29 | 73/194 vs 10/165 |
| WBNB | 97/177 | 7/18 | 0/0 | 0/4 | 0/10 | 0/39, 0/0 | 0/2 | 1/0, 0/1 | 0/5 vs 0/4 |
| WeirdMachine | 477/1589 | 28/68 | 0/21 | 0/31 | 0/23 | 67/126, 0/54 | 12/26 | 1/1, 0/1 | 4/41 vs 1/31 |

Pembacaan yang jujur:

- Cakupan selector eksternal setara (getter heimdall menjadi state
  variable `public`); satu selector stBNB hilang di heimdall. Fungsi
  kita jauh lebih banyak karena internal function dipertahankan;
  heimdall meng-inline semuanya.
- `unknown=0` heimdall bukan kelengkapan: `var_a/var_b/...` tak
  terdefinisi muncul 291× (Morpho), 262× (stBNB), 60×
  (WeirdMachine). Kita bocor sebagai `unknown` bertanda dan `phi`.
- Pesan revert Morpho heimdall ada di `revert("...")` 36×; kita nol.
- **WBNB: heimdall unggul telak.** 97 baris, transfer/approve/deposit
  terbaca langsung bentuk aslinya, getter publik dikenali. Kita
  mendelegasikan ke internal function dan bocor di `name()`/`symbol()`.
- **Morpho: kita lebih bisa dipercaya, heimdall lebih rapi tapi
  menyesatkan.** Setter mereka menjadi `view` tanpa storage write dan
  tanpa emit; `supply`/`borrow`/`repay`/`liquidate` ditandai `view`;
  tuple diratakan, `bytes` hilang, hanya 3 external call dan 3 emit
  tersisa melawan 12 call bernama dan 16 emit kita. Pemangkasan path
  membuang efek samping tanpa penanda.
- **stBNB: heimdall jauh lebih pendek dan kaya pesan** (73 require
  berpesan melawan 10), konstanta name/symbol/decimals pulih — tetapi
  `transferFrom` dan `allowance` menjadi `pure` berisi `require(true)`,
  satu selector hilang, tipe packed tumpang tindih.
- **WeirdMachine: heimdall lebih terbaca, kita lebih lengkap.**
  Cek chief berpesan dan 4 emit pulih di mereka; return enum dan
  mutability benar di kita.

Pola lintas kontrak konsisten: heimdall meng-inline dan memangkas path
sehingga output terstruktur bersih (nol goto/mload/unknown), tetapi
pemangkasan membuang efek tanpa penanda. Kita mempertahankan efek,
call, dan event, tetapi membocorkan IR (`phi`, `unknown`, `storage[`,
goto, mload). Untuk orientasi cepat kontrak sederhana heimdall unggul;
untuk audit, kebersihannya berbahaya justru karena kehilangan jalurnya
tidak terlihat.

Contoh penentu, Morpho `setOwner`: kita menghasilkan guard owner,
write `storage_owner`, dan emit; heimdall menghasilkan fungsi `view`
tanpa write dan tanpa emit, dengan kondisi tautologis. Sebaliknya WBNB
`transferFrom` heimdall bersih persis bentuk aslinya sedangkan kita
mendelegasikan ke `internal_3(...)`.

## 4. Kelemahan heimdall dan kekuatan kita

Fabrikasi diam-diam: placeholder concrete menentukan branch taken,
nilai SLOAD, argumen, caller, sukses call — lalu kedua branch tetap
dieksplorasi dengan state yang mungkin mustahil, tanpa penanda
ketidakpastian di output. `BYTE` membuang indeks byte; operasi signed
dirender unsigned; `ADDMOD`/`MULMOD` kehilangan presisi;
aritmetika wrapping dirender checked. Stack underflow mengarang frame
nol untuk pencatatan; `dup`/`swap` gagal diam-diam; memory di-cap
65536. Tipe tebakan di mana-mana tanpa penanda: kandidat pertama,
`bytes32` default, string-vs-bytes dari nama fungsi, event/error tak
ter-resolve berdeklarasi tanpa parameter, panic revert hilang,
`success/ret0` dideklarasi ulang tiap call. `structure_control_flow`
bisa mengarang `require` dari dua branch revert. Path explosion
eksponensial tanpa merging; clone state per step membuat memori
kuadratik; dedup order-dependent; loop heuristic ambang arbitrer
membuang path utuh; timeout membuang subtree tanpa marker. Tidak
direkonstruksi: loop, internal function/library, modifier, struct/enum
(hanya `.field_N`), ABI decode dinamis, returndata decoding,
constructor/immutable, fallback bila ada selector, proxy, Vyper/Huff.

Di mana pendekatan CFG kita lebih kuat: cakupan selector lengkap dan
terverifikasi, internal function dipertahankan sebagai struktur (bukan
duplikasi), tuple argumen, callback dan event dipertahankan, loop
terstruktur, gerbang kejujuran — nilai tak terbukti bertanda `unknown`,
bukan dikarang — dan tidak ada pemangkasan path diam-diam. Fondasi kita
menghitung tiap basic block sekali; heimdall membayar eksponensial dan
memotong diam-diam saat tidak sanggup.

## 5. Rencana adopsi generik

Prinsip yang diambil adalah arsitektur, bukan kode: implementasi sendiri,
generik, terukur di semua benchmark plus kontrak asing baru sebagai uji
generalisasi sebelum klaim apa pun. Urut prioritas dampak lintas
kontrak:

1. **Provenance melekat pada nilai di titik definisi, IR ter-tipe
   sebagai satu-satunya lapisan recovery.** Akar kebersihan heimdall
   bukan executor-nya melainkan nilai yang tidak pernah kehilangan
   asal-usul dan postprocessor yang bekerja atas pohon `Expr`/
   `Statement`, bukan teks render. Kita sudah punya ekspresi ter-tipe
   sebagian; lengkapi menjadi IR statement ter-tipe penuh dan pindahkan
   recovery permukaan (surface text passes) ke sana. Ukur: `unknown`,
   `phi`, `storage[` mentah turun di keempat benchmark; blind test
   lintas kontrak, bukan satu.
2. **StoragePath semantik + capture preimage keccak saat hash.**
   Identitas storage sebagai path ter-tipe (`Mapping`/`Field`/
   `PackedField`) yang mengalir melewati assignment dan phi dengan
   kesepakatan join, menggantikan kanonisasi teks. Preimage ditangkap
   all-or-nothing saat `SHA3`: lengkap menjadi path, tidak lengkap
   menjadi slice bertanda — primitif kejujuran, bukan tebakan parsial.
   Ukur: `storage[` mentah dan `keccak256` count per benchmark.
3. **Statement hanya di side-effect; temporaries dihapus di IR.**
   Inline single-use, dead variable elimination, variable substitution
   atas subtree identik, simplify identitas — sebagai pass IR generik.
   Ini yang menghapus plumbing compiler tanpa memangkas path. Ukur:
   baris dan `var_` count turun tanpa kehilangan efek (cek jumlah
   storage write/call/emit sebelum-sesudah harus tetap).
4. **Guard menjadi require di structuring, pesan revert dari
   Error(string).** Branch revert tunggal menjadi `require(negasi,
   reason)`; string di-decode dari memory model dengan validasi
   printable; panic dan custom error ditandai, tidak dibuang. Ukur:
   require berpesan per benchmark (stBNB 10 melawan 73 adalah jarak
   terbesar yang terukur).
5. **Getter collapse dan penamaan root lintas fungsi.** Fungsi view
   yang me-return storage access secara unik menjadi `public` state
   variable; nama root konsisten se-kontrak dari getter terbukti,
   diterapkan ke badan fungsi bukan hanya deklarasi. Ukur: fungsi
   eksternal ter-collapse benar, tidak ada getter salah collapse di
   benchmark mana pun.
6. **Tipe dari mask cleanup, dengan penanda tebakan.** Kandidat tipe
   argumen/storage dari lebar mask seperti mereka, tetapi tebakan
   ditandai dan kandidat pertama tidak disajikan sebagai fakta;
   signature dictionary lokal memvalidasi sebelum nama/tipe dipakai.
   Ukur: argumen bertipe benar di benchmark, nol tipe karangan tanpa
   tanda.
7. **Audit akhir identifier-terdeklarasi sebagai metrik gerbang.**
   Setiap identifier di output harus terdeklarasi atau bertanda
   unknown; hitung node unknown/unresolved per benchmark sebagai angka
   kejujuran yang dilaporkan tiap fase, menggantikan kesan bersih.

Eksplisit tidak diadopsi, beserta alasannya:

- **Symbolic/concrete execution per selector sebagai mesin utama** —
  path enumeration eksponensial dengan pemangkasan diam-diam; fondasi
  CFG kita menghitung blok sekali dan tidak membuang efek. Prinsip
  provenance-nya yang dipinjam, bukan executor-nya.
- **Placeholder concrete yang menentukan semantik** — argumen nol,
  caller nol, call selalu sukses menghasilkan setter `view` dan
  `transferFrom` kosong tanpa penanda. Standar kejujuran kita lebih
  ketat dan dipertahankan.
- **Tipe tebakan tanpa penanda dan `bytes32` default** — menyajikan
  tebakan sebagai fakta adalah kegagalan rekonstruksi, bukan
  penyederhanaan.
- **Meng-inline semua internal function** — duplikasi body per path
  membengkakkan kontrak besar dan menghilangkan struktur asli; internal
  function kita dipertahankan, helper compiler saja yang di-inline
  terklasifikasi.
- **Resolusi nama lewat jaringan sebagai ketergantungan** — kamus lokal
  terverifikasi keccak; jaringan boleh memperkaya, tidak boleh menjadi
  syarat output benar.
- **LLM postprocess mengganti source** — rekonstruksi harus terbukti
  dari bytecode, bukan ditulis ulang model.

Pengukuran tiap langkah: tabel metrik yang sama di Morpho, stBNB, WBNB,
WeirdMachine sebelum/sesudah, ditambah minimal satu kontrak asing baru
per fase yang tidak dipakai mengembangkan langkah itu, dan blind test
berkala lintas kontrak. Langkah yang hanya membantu satu benchmark
ditolak sebagai tuning, sesuai aturan generik pemilik.
