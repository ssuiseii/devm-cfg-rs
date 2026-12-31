# Perbandingan output Morpho: evmole.com (A) vs cfg-decompiler pilot (B)

A: `~/workspace/morpho-blind-test/output-a.sol`, 925 baris.
B: `~/workspace/cfg-decompiler/examples/morpho.sol`, 943 baris.

## Kesimpulan

Jumlah baris B sudah sekelas A, tetapi **ketepatan semantiknya belum**.
A bisa dibaca sebagai rekonstruksi kontrak: setiap fungsi publik utuh,
argumen, storage, call, event, dan return terhubung. B adalah kerangka
CFG yang bentuknya mirip, tetapi banyak nilai di dalamnya salah alamat,
salah argumen, atau tidak terdefinisi. Untuk auditor, B saat ini lebih
berbahaya daripada output yang jelas-jelas kasar, karena teksnya terlihat
meyakinkan padahal sebagian isinya tidak bisa dipercaya.

Metrik permukaan (hitungan kemunculan teks):

| Aspek | A | B |
|---|---|---|
| Baris | 925 | 943 |
| Fungsi | 28 | 62 |
| goto | 0 | 15 |
| label_ | 0 | 12 |
| mload | 0 | 22 |
| phi_ | 0 | 32 |
| internal_ | 0 | 67 |
| unknown | 0 | 2 |
| require | 124 | 62 |
| abi.encode | 14 | 12 |
| abi.decode | 22 | 11 |
| keccak256 | 12 | 81 |
| storage_ | 290 | 47 |

Angka `keccak256` dan `storage_` adalah gejala terpenting: A menyelesaikan
akses mapping menjadi `storage_3[var_0].m1_0`, B masih sering berhenti di
hash slot mentah seperti `storage[keccak256(in1 + 64)]`.

## Per aspek

### Struktur fungsi

A: 28 fungsi publik, tidak ada internal function. Logika bersama
(accrue interest, transferFrom check) di-inline ke tiap pemanggil.
Repetitif, tetapi tiap fungsi bisa dibaca mandiri dari atas ke bawah.

B: 28 fungsi publik plus 34 internal function. Secara teori ini lebih
baik dari A (logika bersama ditulis sekali, mis. `internal_21` untuk
accrue interest). Dalam praktiknya internal function B belum bisa
dipercaya: parameternya tidak terpetakan dengan benar (lihat di bawah),
jadi pembaca harus melompat ke definisi yang isinya sendiri rusak.
Contoh terburuk `liquidate`: di A sekitar 110 baris utuh sampai
transferFrom terakhir dan `return (var_34, var_42)`; di B sekitar
30 baris dan berhenti di loop revert `Error(string)` — badan likuidasinya
hilang, digantikan `internal_39(...)` yang isinya pun tidak selesai
(`goto address(param_1); // unresolved dynamic jump`).

### Storage dan struct recovery

Deklarasi B sudah hampir setara A: `struct_2`, `struct_3` enam field
uint128, mapping bersarang, nama dari getter (`storage_owner`,
`storage_feeRecipient`, `storage_isAuthorized`, `storage_nonce`).
Dua selisih deklarasi: `storage_8` di B `mapping(uint256 => address)`
tanpa struct lima field seperti A, dan ada `uint256 storage;` sisa
inferensi yang tidak ada di A.

Masalahnya bukan deklarasi, melainkan pemakaian. A memakai deklarasi itu
di semua tempat. B hanya kadang-kadang:

- `setOwner`: A menulis `storage_owner = arg_0`. B menulis
  `storage[in0] = storage[in0] | address(var_0)` — slot tidak ter-resolve,
  `in0` tidak terdefinisi, dan operasi OR-nya salah baca (assignment
  bersih tampil sebagai OR dengan nilai lama).
- `owner()`: A `return address(storage_owner)`. B
  `return address(storage[in1])`.
- `market`, `position`, `nonce`, `isAuthorized`: B menghitung ulang
  `keccak256(in1 + 64)` dan mengakses `storage[...]` mentah, bukan
  `storage_3[arg_0].m0_0` seperti A.
- `setFeeRecipient`: B `storage_feeRecipient = in1 & in2 | in3` dengan
  guard `var_1 & 0xffff... != storage_feeRecipient` — nilai yang ditulis
  dan syaratnya sama-sama tidak terbaca; A dua require bernama dan satu
  assignment.
- `setFee` B praktis sampah: hash konstanta acak
  `keccak256(0x139d...)`, `keccak256(abi.encode(arg_0.0, arg_0.1))`
  (dua argumen, seharusnya lima), tidak ada cek owner, tidak ada accrue,
  event tidak ter-recovery. A utuh.

Dampak auditor: pertanyaan paling dasar — slot apa yang dibaca/ditulis
fungsi ini — tidak bisa dijawab dari B tanpa menebak.

### ABI encode/decode

B sudah bisa bentuk yang benar di beberapa tempat:
`keccak256(abi.encode(arg_0.0, ..., arg_0.4))` di `accrueInterest`,
`withdrawCollateral`, `liquidate`; `abi.decode(returndata, (uint256))`
setelah borrowRate dan price. Itu setara A.

Tetapi tidak konsisten. Fungsi yang sama polanya di tempat lain jadi
`keccak256(var_0 + 160)` (`repay`, `borrow`, `withdraw`, `supply`),
decode tuple jadi `internal_16(msg.data.length)` / `internal_34(...)`
yang mengembalikan campuran pointer dan argumen tanpa label, dan
`setAuthorizationWithSig` B kehilangan seluruh konstruksi EIP-712:
tidak ada `abi.encodePacked(hex"1901", DOMAIN_SEPARATOR, ...)`, tidak
ada `ecrecover(...)` bernama — diganti `1.staticcall(free_mem + 352, 128)`
dan perbandingan melawan `address(192)` serta `address(13)`, yang
merupakan sisa offset yang salah dibaca sebagai alamat. A menulis
ecrecover dan typehash-nya utuh dalam satu ekspresi.

### External call

A: semua call bernama dengan argumen lengkap dan komentar signature,
mis. `borrowRate(arg_0.0, ..., var_7)`, `transferFrom(msg.sender,
address(this), var_23)`, callback `onMorphoRepay(var_23, arg_4)`,
plus pola cek return bool yang seragam.

B: nama call sering ter-recovery (`borrowRate(...)`, `onMorphoRepay(...)`,
`price()`) tetapi argumennya `...` atau salah:
`borrowRate(address(arg_0.1), address(arg_0.2), address(arg_0.3),
mload(var_0 + 128), ...)` di `createMarket` — argumen pertama hilang dan
urutan bergeser. Target call juga kadang salah:
`address(mload(arg_2 + 64)).staticcall.price()` di `liquidate`
(seharusnya oracle dari tuple argumen), `msg.sender.call.transferFrom(...)`
di `repay`/`supplyCollateral` (seharusnya token), dan transfer dibungkus
`internal_29`/`internal_42`/`internal_43` yang parameternya tidak
terpetakan. Auditor tidak bisa memastikan siapa dipanggil dengan apa —
ini inti analisis reentrancy dan aliran dana.

### Aritmetika dan ketepatan nilai

Ini gap terberat. A menulis aritmetika bunga persis dan bisa diverifikasi:
`var_13 = uint256(storage_3[var_0].m1_0) * (var_11 + var_12 +
var_12 * var_11 / 3e18) / 1e18`, pembulatan share dengan `+1e6`/`+1`
terlihat, arah pembulatan tiap fungsi bisa dicek.

B di `accrueInterest` yang sama:

```solidity
var_7 = ((var_6)) * ((var_6));
var_8 = ((var_7) / 2000000000000000000) * ((phi_34b0_22));
var_9 = ((phi_34c7_20)) + ((phi_34c7_25 / 2000000000000000000));
var_11 = (storage_3[var_1].m1_0) * ((var_10));
var_14 = uint128((((phi_34fb_21 / 1000000000000000000))));
```

Phi yang belum ter-resolve duduk tepat di tengah rumus bunga, konstanta
skala ditulis desimal panjang bukan `2e18`/`1e18`, dan tidak ada cek
`<= type(uint128).max`. Di `borrow`/`supply` argumen fungsi tertukar
peran (hasil decode `internal_34` dipetakan ke var yang kemudian dipakai
sebagai alamat, jumlah, dan penerima secara bergantian), sehingga rumus
share-nya tidak bisa diikuti. `supply` bahkan membuka dengan
`var_25 = unknown; var_26 = unknown;`.

Satu hal yang B lakukan lebih jujur dari A: menandai
`// unresolved phi origins`, `unknown`, dan `// return data not recovered`
secara eksplisit. A tidak pernah menandai ketidakpastian — pembaca tidak
tahu bagian mana yang tebakan. Kejujuran ini harus dipertahankan, tetapi
saat ini terlalu banyak yang ditandai di jalur yang paling penting.

### Revert dan error

A: 124 require, hampir semua dengan pesan asli kontrak
(`"market not created"`, `"insufficient collateral"`,
`"transferFrom returned false"`), revert dari call diteruskan
(`revert(var_9)`), Panic diberi komentar.

B: 62 require, tanpa pesan; sebagian syaratnya salah bentuk
(`require(!var_3 ^ !var_5)`, `require(!var_8 ^ !var_6)` — XOR negasi
sisa pola inconsistent-input yang tidak disederhanakan), dan jalur error
transferFrom berubah jadi `internal_31(...)` plus loop atas konstanta
selector `Error(string)`. Auditor kehilangan peta validasi kontrak:
syarat apa yang dijaga dan dengan pesan apa.

### Penamaan

Setara di permukaan: nama fungsi dan selector sama, argumen `arg_N`,
tuple `arg_0.0`..`arg_0.4`, konstanta `AUTHORIZATION_TYPEHASH` dan
`const_ec6ac4ec` sama persis, nama storage dari getter sama.
B kalah di event: deklarasi B tanpa `indexed` dan urutan acak, emit-nya
sering salah data (`emit SupplyCollateral(indexed: var_12, ...,
0xffffffffffffffffffffffffffffffff)`, `emit Withdraw(..., 2752)`,
`emit AccrueInterest(...); // event data not recovered`), sedangkan A
menulis indexed dan data lengkap. `DOMAIN_SEPARATOR` di B `view`,
di A `pure` — kecil, tetapi menunjukkan mutability B belum tepat.

### Sisa plumbing

B masih membawa goto/label (15/12), internal function (67 kemunculan),
mload (22), `free_mem`, `returndatasize()` mentah, cek panjang returndata
yang diulang manual, dan `return mem[in0..in0 + in1]`. A nol untuk
semuanya kecuali satu mstore di `extSloads`. Plumbing ini bukan sekadar
kosmetik: `goto label_0x345f` di tengah accrue interest dan
`goto 0; // unresolved dynamic jump` di akhir `repay` membuat alur
kontrol tidak bisa dipercaya — pembaca tidak tahu apakah kode sesudahnya
terjangkau.

### Risiko salah baca auditor

Tiga kelas risiko di B, urut bahaya:

1. **Salah tapi meyakinkan.** `storage[in0] = storage[in0] | address(var_0)`,
   `msg.sender.call.transferFrom(...)`, `address(192)` sebagai pihak
   yang diautorisasi, guard XOR. Teksnya berbentuk kode normal; auditor
   yang percaya akan menyimpulkan hal yang salah tentang siapa bisa
   memindahkan dana.
2. **Hilang diam-diam.** Badan `liquidate`, cek owner di `setFee`,
   konstruksi EIP-712. Tidak ada penanda bahwa bagian itu hilang selain
   komentar unstructured di akhir fungsi.
3. **Tidak terdefinisi.** `in0`..`in8`, phi unresolved, `unknown`.
   Ini yang paling aman dari ketiganya karena terlihat rusak, tetapi
   jumlahnya besar dan duduk di jalur aritmetika inti.

A punya risiko kelas pertama dalam dosis kecil (lihat cacat A di bawah)
tetapi tidak punya kelas kedua dan ketiga yang terlihat.

## Di mana B sudah setara atau lebih baik

- Deklarasi storage/struct dan konstanta: hampir identik dengan A.
- Semua 28 selector ter-enumerasi dengan nama dan tipe argumen yang sama,
  termasuk tuple MarketParams dan bytes.
- Bentuk `keccak256(abi.encode(...))` dan `abi.decode(returndata, ...)`
  sudah benar di fungsi yang berhasil.
- Nama external call dan callback ter-recovery.
- Logika bersama sebagai internal function adalah desain yang lebih baik
  dari inline berulang ala A — kalau parameternya benar, B akan lebih
  mudah diaudit daripada A, bukan sekadar setara.
- Penanda ketidakpastian eksplisit (`unknown`, unresolved phi,
  return data not recovered). A tidak punya ini.

## Cacat A sendiri

- Accrue interest dan cek transferFrom di-copy ke tujuh fungsi; perubahan
  perilaku antar salinan sulit dibandingkan.
- Sisa mentah: `storage_3[var_0].slot[1]`, `storage_8[var_0].m0.bits[0:160]`,
  `calldatacopy`/`mstore`/`abi.encodeRaw` di `extSloads`,
  `return var_32; // raw`.
- Idiom min/max dan saturating subtraction tampil sebagai ekspresi XOR
  yang tidak dijelaskan (`115e16 ^ unchecked(...)`), `div(1e36, var_29)`
  tanpa konteks, assert Panic(0x12) yang sebenarnya cek pembagi.
- Penulisan bool packed di `setAuthorizationWithSig` tampil sebagai
  manipulasi bytes32 yang sulit dibaca.
- Semua variabel `var_N` tanpa nama semantik; tidak ada penanda
  ketidakpastian sama sekali.

## Prioritas perbaikan B

1. **Pemetaan parameter internal function dan penghapusan `inN`.**
   Akar dari sebagian besar kerusakan: nilai yang masuk internal function
   tidak terikat ke parameter bernama, sehingga badan fungsi membaca
   `in0`..`in8` dan pemanggil mengoper argumen yang bergeser. Selama ini
   belum beres, perbaikan lain di atasnya tidak bisa dipercaya.
   Dampak: membuka `liquidate`, `borrow`, `supply`, accrue bersama.
2. **Kanonisasi akses storage.** Setiap hash slot mapping harus
   ter-resolve ke deklarasi (`storage_3[key].m1_0`) atau ditandai
   unresolved; dilarang render `storage[keccak256(in1 + 64)]` dan
   `storage[in0]` sebagai kode normal. Termasuk assignment packed yang
   bersih, bukan OR dengan nilai lama.
3. **Gerbang kejujuran render.** Nilai yang tidak terbukti (target call,
   argumen, alamat dari offset, guard) ditandai unknown/unresolved,
   bukan dirender sebagai kode meyakinkan. Ini mengubah kelas risiko
   pertama menjadi ketiga — jauh lebih aman untuk auditor, dan murah
   dibanding recovery penuh.
4. **Argumen external call lengkap dan target benar**, termasuk pola
   cek return bool transfer/transferFrom sebagai satu idiom bernama,
   dan callback dengan argumen bytes-nya. Tanpa ini analisis aliran
   dana dan reentrancy tidak mungkin.
5. **Phi unresolved di jalur aritmetika** (accrue interest, share
   conversion) sampai nol di fungsi ekonomi inti; konstanta skala
   dirender `1e18`/`2e18`/`1e6`; cek uint128 max sebagai require.
   Ini syarat verifikasi pembulatan.
6. **Event dan return recovery**: indexed, data emit yang benar,
   return tuple bukan `mem[...]`. Murah, dampak pemahaman besar.
7. **Pesan revert** dari Error(string) dan penyederhanaan guard
   (`!a ^ !b` menjadi `(a == 0) != (b == 0)`), mutability tepat.
8. **Goto/label dan cek returndata manual** dirapikan terakhir;
   sebagian akan hilang sendiri setelah prioritas 1 dan 4.

Tidak layak dikejar sekarang: menamai variabel semantik melampaui A,
menghilangkan internal function demi meniru A (desain B lebih baik),
mengejar selisih 18 baris, dan membersihkan `extSloads` melebihi A
sebelum fungsi ekonomi inti benar.
