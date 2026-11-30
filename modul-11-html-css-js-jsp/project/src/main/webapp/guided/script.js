nama = 1;

var data = ['satu', 2, true];
var arr2 = [[1, 2], ['satu', 'dua']];

data[2];
arr2[1][0];
data[10];

data.push('d');
data.pop();
data.length;

var objek_kosong = {};
var mobil = {
    "warna-badan": "merah",
    "nomor-polisi": "BK1234AB"
};

var jadwal = {
    platform: 34,
    telah_berangkat: false,
    tujuan: "Medan",
    asal: "Jakarta"
};

var gelar;
var pendidikan = "S2";
if (pendidikan === "S1") {
    gelar = "Sarjana";
} else if (pendidikan === "S2") {
    gelar = "Master";
} else if (pendidikan === "S3") {
    gelar = "Doktor";
} else {
    gelar = "Tidak diketahui";
}

console.log("Warna mobil:", mobil["warna-badan"]);
console.log("Nomor polisi:", mobil["nomor-polisi"]);
console.log("Tujuan jadwal:", jadwal.tujuan);
console.log("Gelar:", gelar);