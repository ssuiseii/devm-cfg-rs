# Blind test Morpho — putaran 2

Sumber tunggal: `examples/morpho.sol`. Jawaban di bawah hanya dari teks file itu; hal yang tidak bisa dipastikan ditandai eksplisit.

## 1. Jenis kontrak

Kontrak lending dengan banyak market terisolasi: pengguna supply aset untuk memperoleh posisi/shares, supply collateral, borrow melawan collateral, repay, withdraw, dan posisi yang tidak sehat dapat dilikuidasi. Kontrak juga menyediakan flash loan dan callback ke pemanggil (`onMorphoSupply`, `onMorphoRepay`, `onMorphoSupplyCollateral`, `onMorphoFlashLoan`), jadi integrator kontrak lain adalah pengguna kelas satu.

## 2. Operasi utama yang memindahkan dana

- `supply(marketParams, assets, shares, onBehalf, data)` — menambah supply di satu market untuk `onBehalf`, mencatat posisi, callback opsional, lalu menarik token via helper transferFrom.
- `supplyCollateral(marketParams, assets, onBehalf, data)` — menambah collateral posisi, callback opsional, lalu `transferFrom`.
- `borrow(marketParams, assets, shares, onBehalf, receiver)` — menambah utang posisi `onBehalf` (sendiri atau terotorisasi), cek kesehatan, lalu mengirim aset ke receiver lewat helper transfer.
- `repay(marketParams, assets, shares, onBehalf, data)` — mengurangi utang, callback opsional, lalu menarik token.
- `withdraw(marketParams, assets, shares, onBehalf, receiver)` — mengurangi supply, mengirim aset ke receiver.
- `withdrawCollateral(marketParams, assets, onBehalf, receiver)` — seharusnya mengurangi collateral dan mengirimnya ke receiver, tetapi badan fungsi yang ter-render rusak (lihat pertanyaan 5/10), jadi detailnya tidak terbukti dari teks.
- `liquidate(marketParams, borrower, seizedAssets, repaidShares, data)` — seharusnya melikuidasi borrower; badan fungsi degenerasi, detail tidak terbukti.
- `flashLoan(token, assets, data)` — mengirim token ke pemanggil, callback `onMorphoFlashLoan`, lalu menarik kembali jumlah yang sama; tidak terlihat fee flash loan di teks.
- `accrueInterest(marketParams)` dan `createMarket(marketParams)` tidak memindahkan dana pengguna secara langsung, tetapi mengubah state market.

Argumen assets/shares berpasangan di supply/borrow/repay/withdraw menunjukkan pemanggil dapat menentukan salah satu sisi konversi; persisnya aturan "salah satu harus nol" tidak terbaca bersih karena guard-nya ter-render sebagai XOR atas nilai `free_mem`/hash yang mangled.

## 3. Identitas dan parameter market

Market diidentifikasi `bytes32 id = keccak256(abi.encode(arg_0.0, arg_0.1, arg_0.2, arg_0.3, arg_0.4))`, dengan tuple `(address,address,address,address,uint256)`. `createMarket` menyimpan kelimanya ke `storage_8[id]` dan `idToMarketParams(id)` mengembalikannya, jadi parameter market dapat dibaca kembali dari id.

Peran tiap field tidak bernama di teks. Yang terbukti dari pemakaian: field ketiga (`arg_0.3`) adalah alamat yang harus terdaftar di `storage_isIrmEnabled` dan yang dipanggil `borrowRate(...)`, jadi itu interest rate model. Field kelima (`arg_0.4`, uint256) harus terdaftar di `storage_isLltvEnabled`, jadi itu LLTV. Dua field alamat pertama dipakai sebagai token dalam pola transfer dan satu field alamat lain dipanggil `price()` di jalur borrow/liquidate, tetapi pemetaan persis loan token / collateral token / oracle tidak dapat dipaku hanya dari teks ini karena banyak operand call tidak ter-recovery.

Syarat pembuatan market terbaca penuh di `createMarket`: IRM harus enabled, LLTV harus enabled, dan market belum ada (`storage_3[id].m2_0 == 0`, field yang kemudian diisi `block.timestamp`). Setelah state ditulis dan event `CreateMarket` diterbitkan, bila IRM bukan alamat nol, kontrak memanggil `borrowRate(...)` sekali — tampaknya inisialisasi/pemanasan rate model; argumen call-nya sebagian tidak ter-recovery. Syarat pemakaian market di fungsi lain tidak selalu terbaca: `accrueInterest` mensyaratkan `m2_0 != 0` (market sudah dibuat), tetapi guard setara di supply/borrow ter-render mangled.

State market `storage_3[id]` adalah struct enam field uint128 ter-pack; dari pemakaian, `m0_0`/`m0_16` bergerak bersama supply, `m1_0`/`m1_16` bersama borrow, `m2_0` adalah timestamp update terakhir, `m2_16` adalah fee. Nama semantik persis tiap field (totalSupplyAssets vs totalSupplyShares dan seterusnya) disimpulkan dari pola, bukan dinyatakan teks. Posisi pengguna `storage_2[id][user]` punya tiga field: satu uint256 dan dua uint128.

## 4. Alur supply

1. `require(!msg.value)` terbaca; decode argumen lewat `internal_16`.
2. Id market dihitung dari tuple; guard assets/shares ter-render `require(!free_mem ^ !hash)` — bentuk XOR-nya terlihat, operand-nya tidak, jadi aturan persisnya tidak terbukti.
3. `internal_21(...)` dipanggil sebelum perubahan posisi — dari isinya itu accrue interest market.
4. Konversi assets↔shares lewat `internal_14`/`internal_22` dengan offset `1e6` yang khas pola virtual shares/assets; tetapi helper pembaginya ter-render `unknown / unknown`, jadi rumus dan arah rounding tidak dapat diverifikasi.
5. Total supply market (`storage_3[...].m0_0`) ditambah, posisi `onBehalf` ditambah; sebagian akses posisi masih `storage[...]` slot tidak ter-recovery, jadi field persis yang ditulis tidak semuanya terbukti.
6. Event `Supply` diterbitkan, tetapi indexed field-nya sebagian mangled.
7. Bila data callback tidak kosong: pemanggil harus kontrak (`extcodesize(msg.sender) != 0`), dipanggil `onMorphoSupply(...)` dengan argumen tidak ter-recovery, kegagalan callback membatalkan transaksi.
8. Terakhir token ditarik lewat `internal_29`, yang melakukan `transferFrom` dan memeriksa return bool, revert dengan pesan "transferFrom returned false" yang terlihat sebagai konstanta hex. Target token dan jumlah persis di call tidak ter-recovery, jadi "token apa, berapa, dari siapa" adalah inferensi dari pola, bukan bukti teks.

Urutan state → event → callback → transferFrom terbaca; itu berarti callback terjadi sebelum token benar-benar masuk, fakta yang penting dan terbukti dari urutan teks.

## 5. Alur borrow dan health check

Yang terbaca: guard assets/shares berbentuk XOR mangled; receiver tidak boleh nol (`require(address(var_2) != 0)`, walau pemetaan variabelnya tidak sepenuhnya pasti); pemanggil harus `onBehalf` sendiri atau terotorisasi di `storage_isAuthorized`; accrue interest dijalankan; utang posisi dan total borrow market ditambah (sebagian lewat slot tidak ter-recovery, dan satu penulisan bahkan ke `storage_3[0]` yang jelas salah render); lalu `internal_38(...)` dipanggil dan hasilnya di-require; ada require tambahan membandingkan dua field storage yang operand-nya mangled; event `Borrow` diterbitkan; aset dikirim lewat helper transfer.

Health check-nya sendiri ada di `internal_38`/`internal_39`: bila posisi tidak punya utang, langsung lolos; selain itu oracle dipanggil `price()` (target render `unknown.staticcall.price()`), harga di-decode, lalu `internal_39` menghitung sesuatu dengan `1e36` dan field posisi/market. Tetapi pertidaksamaan akhirnya tidak ada di teks: `internal_39` berakhir unresolved dynamic jump, dan `internal_38` mengembalikan `unknown`. Jadi kondisi kesehatan persisnya — collateral × harga × LLTV melawan utang, atau bentuk lain — tidak dapat dinyatakan dari file ini. Kegagalan check tampaknya revert (require atas hasil), tetapi pesan dan kondisi pemicunya tidak terbukti.

`withdrawCollateral` lebih rusak lagi: ada `require(0)` di badan fungsi, yang secara harfiah berarti selalu revert — jelas artefak dekompilasi, bukan perilaku asli, dan membuat alur penarikan collateral tidak dapat diaudit dari teks ini.

## 6. Liquidation

Tidak terjawab dari teks. Badan `liquidate` yang ter-render: hitung id market, accrue interest, panggil `price()` ke target `unknown`, decode harga, panggil `internal_39` (helper health yang sama, berakhir unresolved jump), lalu loop degenerasi dan `revert(Error(string))`, dengan unresolved dynamic jump di akhir.

Siapa boleh memanggil, kondisi posisi yang boleh dilikuidasi, rumus seized/repaid, insentif/bonus likuidator, perlakuan bad debt, callback likuidasi, dan ke mana dana bergerak — semuanya tidak ada di teks yang ter-render. Nama parameter (`borrower`, dua uint256, bytes data) dan event yang tidak ada untuk liquidation di daftar event adalah satu-satunya petunjuk bentuknya. Ini lubang terbesar file ini.

## 7. Interest accrual

Trigger: `accrueInterest` publik per market, dan internal yang sama (`internal_21`) dipanggil di awal supply/borrow/repay dan operasi lain, jadi bunga diakru secara lazy saat market disentuh. Bila `block.timestamp` sama dengan timestamp tersimpan, langsung return.

Sumber rate: alamat IRM dari parameter market dipanggil `borrowRate(...)`, hasil uint256 di-decode. Argumen call tidak ter-recovery. Rate dikalikan selang waktu, lalu ada polinomial kuadrat/kubik dengan pembagi `2e18` dan `3e18` — bentuk Taylor compounding terbaca — tetapi operand phi-nya unresolved (`phi_34b0_23`, `phi_34c7_21`, dan kawan-kawan), jadi koefisien dan rounding persisnya tidak terverifikasi.

Hasil bunga ditambahkan ke field borrow market (`m1_0`) dan field supply (`m0_0`). Bila fee market (`m2_16`) bukan nol, sebagian bunga dikonversi jadi shares dan ditambahkan ke posisi `storage_feeRecipient` di market itu (`storage_2[id][feeRecipient].m0`), jadi fee dibayar sebagai supply shares ke fee recipient, bukan token keluar. Event `AccrueInterest` diterbitkan dengan data tidak ter-recovery. Penulisan timestamp terakhir ter-render rusak (`storage[keccak(mem[3..3])].m2 = ... | block.timestamp & 2`), jadi update timestamp-nya disimpulkan, tidak terbukti bersih.

Siapa menetapkan fee: `setFee(marketParams, fee)` ada dan terlihat batas `25e16` (25%) di teks, tetapi guard owner-nya tidak terbaca — badan fungsi penuh hash slice tidak ter-recovery dan penulisan fee ke slot tidak ter-recovery. Jadi "owner menetapkan fee maksimum 25%" adalah dugaan kuat dari nama dan konstanta, bukan bukti dari teks.

## 8. Peran privileged

- `storage_owner` dan `owner()` terbaca. `setOwner(newOwner)` terbaca hampir penuh: hanya owner saat ini, owner baru harus berbeda, state ditulis, event `SetOwner`. Jadi kepemilikan dapat berpindah tangan, satu langkah, tanpa proses accept yang terlihat. Penulisan `storage_owner = storage_owner | address(var_0)` adalah render OR yang janggal — bila harfiah, bit owner lama tidak pernah dibersihkan; hampir pasti artefak packed-write, tetapi dari teks saja tidak bisa dipastikan.
- `enableIrm(address)` dan `enableLltv(uint256)` ada, menulis flag enabled dan menerbitkan event, dan `enableLltv` terlihat mensyaratkan nilai `< 1e18`. Tetapi guard owner di keduanya tidak terbaca: operand-nya hash slice/`free_mem` mangled. Apakah hanya owner yang bisa meng-enable, tidak terbukti dari teks.
- `setFeeRecipient(address)` ter-render rusak: guard membandingkan terhadap `storage_feeRecipient` dengan operand mangled, lalu `storage_feeRecipient = 0 | unknown`. Siapa boleh memanggil dan nilai apa yang ditulis tidak terbukti.
- `setFee` sama: batas 25% terlihat, guard tidak.

Jadi daftar kemampuan privileged terbaca dari nama fungsi, tetapi otorisasi persisnya hanya terbukti untuk `setOwner`.

## 9. Authorization dan signature

Jalur langsung terbaca penuh: `setAuthorization(authorized, bool)` menulis `storage_isAuthorized[msg.sender][authorized]`, mensyaratkan nilai berubah dari yang tersimpan, menerbitkan `SetAuthorization`. `isAuthorized(authorizer, authorized)` membacanya. Borrow/withdraw memeriksa mapping ini bila pemanggil bukan pemilik posisi.

Jalur signature: `setAuthorizationWithSig((address,address,bool,uint256,uint256), (uint8,bytes32,bytes32))` dengan `AUTHORIZATION_TYPEHASH` EIP-712 yang terbaca utuh, `DOMAIN_SEPARATOR()` mengembalikan konstanta, deadline diperiksa (`block.timestamp <= arg_0.4`), nonce di-increment dan dicocokkan, digest dibangun lewat dua keccak atas slice memori tidak ter-recovery, lalu `ecrecover` lewat staticcall ke alamat 1, dan alamat hasil recovery dibandingkan — tetapi yang dibandingkan render-nya `unknown`, dan penulisan akhirnya `storage_isAuthorized[unknown][AUTHORIZATION_TYPEHASH] = ...`, yang jelas salah alamat render. Event `IncrementNonce` dan `SetAuthorization` diterbitkan dengan field mangled.

Jadi bentuk EIP-712-nya terbukti ada, tetapi konstruksi digest persis, urutan nonce terhadap pemeriksaan, dan bahwa recovered harus sama dengan authorizer tidak dapat diverifikasi dari teks. `nonce(address)` getter terbaca.

## 10. Hal berbahaya/mengejutkan dan obstruksi

Tidak ada klaim vulnerability yang bertanggung jawab dapat dibuat dari teks ini; yang terlihat adalah artefak dekompilasi yang bila dibaca harfiah tampak berbahaya: `withdrawCollateral` dengan `require(0)`, `liquidate` yang selalu revert, `setOwner` yang meng-OR owner baru ke owner lama, penulisan borrow ke `storage_3[0]`, otorisasi signature yang menulis ke kunci `AUTHORIZATION_TYPEHASH`. Auditor yang mempercayai teks ini mentah-mentah akan melaporkan bug yang tidak ada; auditor yang mengabaikannya kehilangan kemampuan membuktikan yang sebenarnya. Hal mengejutkan yang tampaknya asli: callback supply/repay terjadi sebelum token ditarik, flash loan tanpa fee yang terlihat, dan `extSloads` yang mengekspos pembacaan slot mentah.

Tiga obstruksi teratas:

1. **Fungsi ekonomi inti hilang atau degenerasi.** Liquidation tidak ada badannya, health check berakhir unresolved jump dan return `unknown`, `withdrawCollateral` mengandung `require(0)`. Tiga pertanyaan audit terpenting tidak dapat dijawab.
2. **Operand dan slot tidak ter-recovery di jalur dana.** `unknown`, `storage[...]` slot tidak ter-recovery, hash slice memori, argumen call `(...)` tidak ter-recovery, target `unknown.staticcall.price()`. Jumlah, token, dan tujuan aliran dana sering inferensi pola, bukan bukti. Nilai tak terbukti sekarang ditandai jujur sebagai `unknown` — itu perbaikan nyata untuk keamanan baca — tetapi jumlahnya masih besar.
3. **Matematika inti tidak terverifikasi.** Phi unresolved di polinomial bunga, helper konversi shares/assets ter-render `unknown / unknown`, guard assets/shares dan guard owner di fungsi admin mangled. Rumus, rounding, dan otorisasi tidak bisa dipaku.

## Skor

**Readability: 6/10.** Bisakah audit hanya dari file ini? Tidak. File ini sekarang peta arsitektur yang jujur: market, parameter, storage, authorization langsung, setOwner, bentuk accrue dan supply terbaca, dan yang tidak terbukti ditandai `unknown` alih-alih dikarang. Tetapi liquidation, health check, withdrawCollateral, rumus konversi, dan guard admin tidak ada di teks, jadi kesimpulan audit apa pun tentang keamanan dana akan melampaui bukti.
