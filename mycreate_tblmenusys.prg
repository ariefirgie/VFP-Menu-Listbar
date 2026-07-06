SET PROCEDURE TO setlib.prg ADDITIVE


CREATE CURSOR curoleuser (role_name C(30))

SELECT curoleuser
ZAP

INSERT INTO curoleuser VALUES ("ADMIN")
INSERT INTO curoleuser VALUES ("KASIR")
INSERT INTO curoleuser VALUES ("SUPERVISOR")
INSERT INTO curoleuser VALUES ("MANAGER")


CREATE CURSOR curMenu ;
	(tipe C(10), ;
	 group_id I, ;
	 group_code C(30), ;
	 item_code C(30), ;
	 prn_code C(30), ;
 	 level_no I, ;
	 caption C(80), ;
	 icon C(150), ;
	 urut I, ;
	 command C(150), ;
	 form_name C(80), ;
	 role C(30), ;
	 enabled L, ;
	 descrip C(200))
 

*========================
* GROUP MENU
*========================
INSERT INTO curMenu VALUES ("GROUP", 1, "Master", "", "", 1, "Master", "icons\kalender.png", 1, "", "", GetRoleByNo("curoleuser", "1,2"), .T., "Menu Master")
INSERT INTO curMenu VALUES ("GROUP", 2, "Inventaris", "", "", 1, "Inventaris", "icons\helpme.png", 2, "", "", GetRoleByNo("curoleuser", "1,2"), .T., "Menu Inventaris")
INSERT INTO curMenu VALUES ("GROUP", 3, "Persediaan", "", "", 1, "Persediaan", "", 3, "", "", GetRoleByNo("curoleuser", "1"), .T., "Menu Persediaan")
INSERT INTO curMenu VALUES ("GROUP", 4, "Marketing", "", "", 1, "Marketing", "", 4, "", "", GetRoleByNo("curoleuser", "1"), .T., "Menu Marketing")
INSERT INTO curMenu VALUES ("GROUP", 5, "Purchasing", "", "", 1, "Purchasing", "", 5, "", "", GetRoleByNo("curoleuser", "1"), .T., "Menu Purchasing")
INSERT INTO curMenu VALUES ("GROUP", 6, "Finance", "", "", 1, "Finance", "", 6, "", "", GetRoleByNo("curoleuser", "1"), .T., "Menu Finance")
INSERT INTO curMenu VALUES ("GROUP", 7, "Akuntansi", "", "", 1, "Akuntansi", "icons\setting.png", 7, "", "", GetRoleByNo("curoleuser", "1"), .T., "Menu Akuntansi")
INSERT INTO curMenu VALUES ("GROUP", 8, "Laporan", "", "", 1, "Laporan", "icons\setting.png", 7, "", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Menu Laporan")

*========================
* ITEM MENU
*========================
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "001", "", 1, "Negara", "icons\kal.png", 1, "", "frm_mnegara", GetRoleByNo("curoleuser", "1,2"), .T., "Data Negara")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "002", "", 1, "Provinsi", "", 2, "PROC:OpenMstProvinsi", "", GetRoleByNo("curoleuser", "1,2"), .T., "Data Provinsi")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "003", "", 1, "Kabupaten", "", 3, "", "", GetRoleByNo("curoleuser", "1,2"), .T., "Data Kabupaten")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "004", "", 1, "Kecamatan", "", 4, "", "", GetRoleByNo("curoleuser", "1,2"), .T., "Data Kecamatan")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "005", "", 1, "Divisi", "", 5, "", "", GetRoleByNo("curoleuser", "1,2"), .T., "Data Divisi")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "006", "", 1, "Departemen", "", 6, "", "", GetRoleByNo("curoleuser", "1"), .T., "Data Departemen")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "007", "", 1, "Sub Departemen", "", 7, "", "", GetRoleByNo("curoleuser", "1"), .T., "Sub Departemen")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "008", "", 1, "Daftar Gudang", "", 8, "", "", GetRoleByNo("curoleuser", "1"), .T., "Daftar Gudang")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "009", "", 1, "Lokasi Stock", "", 9, "", "", GetRoleByNo("curoleuser", "1"), .T., "Data Lokasi Stock")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "010", "", 1, "Letak / Rak", "", 10, "", "", GetRoleByNo("curoleuser", "1"), .T., "Data Rak")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "011", "", 1, "Merk", "", 11, "", "", GetRoleByNo("curoleuser", "1"), .T., "Data Merk")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "012", "", 1, "Kategori Barang", "", 12, "", "", GetRoleByNo("curoleuser", "1"), .T., "Kategori Barang")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "013", "", 1, "Satuan", "", 13, "", "", GetRoleByNo("curoleuser", "1"), .T., "Data Satuan")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "014", "", 1, "Item Stock", "", 14, "", "", GetRoleByNo("curoleuser", "1"), .T., "Data Item Stock")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "015", "", 1, "Stock Equivalen", "", 15, "", "", GetRoleByNo("curoleuser", "1"), .T., "Stock Equivalen")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "016", "", 1, "Kelompok Suplier", "", 16, "", "", GetRoleByNo("curoleuser", "1"), .T., "Kelompok Suplier")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "017", "", 1, "Data Suplier", "", 17, "", "", GetRoleByNo("curoleuser", "1"), .T., "Data Suplier")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "018", "", 1, "Group Customer", "", 18, "", "", GetRoleByNo("curoleuser", "1"), .T., "Group Customer")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "019", "", 1, "Data Customer", "", 19, "", "", GetRoleByNo("curoleuser", "1"), .T., "Data Customer")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "020", "", 1, "Data Salesman", "", 20, "", "", GetRoleByNo("curoleuser", "1"), .T., "Data Salesman")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "021", "", 1, "Data Expedisi", "", 21, "", "", GetRoleByNo("curoleuser", "1"), .T., "Data Expedisi")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "022", "", 1, "Valas", "", 22, "", "", GetRoleByNo("curoleuser", "1"), .T., "Data Valas")
INSERT INTO curMenu VALUES ("ITEM", 1, "Master", "023", "", 1, "Bank", "", 23, "", "frm_mbank", GetRoleByNo("curoleuser", "1"), .T., "Data Bank")

INSERT INTO curMenu VALUES ("ITEM", 2, "Inventaris", "001", "", 1, "Kategori Asset", "", 1, "", "", GetRoleByNo("curoleuser", "1,2"), .T., "Kategori Asset")
INSERT INTO curMenu VALUES ("ITEM", 2, "Inventaris", "002", "", 1, "Lokasi Asset", "", 2, "", "", GetRoleByNo("curoleuser", "1,2"), .T., "Lokasi Asset")
INSERT INTO curMenu VALUES ("ITEM", 2, "Inventaris", "003", "", 1, "Merk Asset", "", 3, "", "", GetRoleByNo("curoleuser", "1"), .T., "Merk Asset")
INSERT INTO curMenu VALUES ("ITEM", 2, "Inventaris", "004", "", 1, "Metode Penyusutan Asset", "", 4, "", "", GetRoleByNo("curoleuser", "1"), .T., "Metode Penyusutan Asset")
INSERT INTO curMenu VALUES ("ITEM", 2, "Inventaris", "005", "", 1, "Status Asset", "", 5, "", "", GetRoleByNo("curoleuser", "1"), .T., "Status Asset")
INSERT INTO curMenu VALUES ("ITEM", 2, "Inventaris", "006", "", 1, "Data Asset", "", 6, "", "", GetRoleByNo("curoleuser", "1,2"), .T., "Data Asset")
INSERT INTO curMenu VALUES ("ITEM", 2, "Inventaris", "007", "", 1, "Unit Penerimaan Asset", "", 7, "", "", GetRoleByNo("curoleuser", "1"), .T., "Unit Penerimaan Asset")
INSERT INTO curMenu VALUES ("ITEM", 2, "Inventaris", "008", "", 1, "Mutasi Asset", "", 8, "", "", GetRoleByNo("curoleuser", "1"), .T., "Mutasi Asset")
INSERT INTO curMenu VALUES ("ITEM", 2, "Inventaris", "009", "", 1, "Maintenance Asset", "", 9, "", "", GetRoleByNo("curoleuser", "1"), .T., "Maintenance Asset")
INSERT INTO curMenu VALUES ("ITEM", 2, "Inventaris", "010", "", 1, "Penyusutan Asset", "", 10, "", "", GetRoleByNo("curoleuser", "1"), .T., "Penyusutan Asset")
INSERT INTO curMenu VALUES ("ITEM", 2, "Inventaris", "011", "", 1, "Perubahan Asset", "", 11, "", "", GetRoleByNo("curoleuser", "1"), .T., "Perubahan Asset")
INSERT INTO curMenu VALUES ("ITEM", 2, "Inventaris", "012", "", 1, "Penghapusan Asset", "", 12, "", "", GetRoleByNo("curoleuser", "1"), .T., "Penghapusan Asset")
INSERT INTO curMenu VALUES ("ITEM", 2, "Inventaris", "013", "", 1, "Perencanaan Lelang sset", "", 13, "", "", GetRoleByNo("curoleuser", "1"), .T., "Perencanaan Lelang Asset")
INSERT INTO curMenu VALUES ("ITEM", 2, "Inventaris", "014", "", 1, "Penjualan Asset", "", 14, "", "", GetRoleByNo("curoleuser", "1"), .T., "Penjualan Asset")

INSERT INTO curMenu VALUES ("ITEM", 3, "Persediaan", "001", "", 1, "Permintaan Barang", "", 1, "", "", GetRoleByNo("curoleuser", "1"), .T., "Penerimaan Barang")
INSERT INTO curMenu VALUES ("ITEM", 3, "Persediaan", "002", "", 1, "Penerimaan Gudang", "", 2, "", "", GetRoleByNo("curoleuser", "1"), .T., "Penerimaan Gudang")
INSERT INTO curMenu VALUES ("ITEM", 3, "Persediaan", "003", "", 1, "Distribusi Barang", "", 3, "", "", GetRoleByNo("curoleuser", "1"), .T., "Distribusi Barang")
INSERT INTO curMenu VALUES ("ITEM", 3, "Persediaan", "004", "", 1, "Mutasi Stock", "", 4, "", "", GetRoleByNo("curoleuser", "1"), .T., "Mutasi Stock")
INSERT INTO curMenu VALUES ("ITEM", 3, "Persediaan", "005", "", 1, "Monitoring Stock", "", 5, "", "", GetRoleByNo("curoleuser", "1"), .T., "Monitoring Stock")
INSERT INTO curMenu VALUES ("ITEM", 3, "Persediaan", "006", "", 1, "Peminjaman Barang", "", 6, "", "", GetRoleByNo("curoleuser", "1"), .T., "Peminjaman Barang")

INSERT INTO curMenu VALUES ("ITEM", 4, "Marketing", "001", "", 1, "Kontrak Penjualan", "", 1, "", "", GetRoleByNo("curoleuser", "1"), .T., "Kontrak Penjualan")
INSERT INTO curMenu VALUES ("ITEM", 4, "Marketing", "002", "", 1, "Harga Jual CPO & Kernel", "", 2, "", "", GetRoleByNo("curoleuser", "1"), .T., "Harga Jual CPO & Kernel")
INSERT INTO curMenu VALUES ("ITEM", 4, "Marketing", "003", "", 1, "Delivery Point", "", 3, "", "", GetRoleByNo("curoleuser", "1"), .T., "Delivery Point")
INSERT INTO curMenu VALUES ("ITEM", 4, "Marketing", "004", "", 1, "Stock CPO", "", 4, "", "", GetRoleByNo("curoleuser", "1"), .T., "Stock CPO")
INSERT INTO curMenu VALUES ("ITEM", 4, "Marketing", "005", "", 1, "Stock Kernel", "", 5, "", "", GetRoleByNo("curoleuser", "1"), .T., "Stock Kernel")
INSERT INTO curMenu VALUES ("ITEM", 4, "Marketing", "006", "", 1, "Produksi Per PKS", "", 6, "", "", GetRoleByNo("curoleuser", "1"), .T., "Produksi Per PKS")
INSERT INTO curMenu VALUES ("ITEM", 4, "Marketing", "007", "", 1, "Stock In Transit", "", 7, "", "", GetRoleByNo("curoleuser", "1"), .T., "Stock In Transit")
INSERT INTO curMenu VALUES ("ITEM", 4, "Marketing", "008", "", 1, "Jadwal Pengiriman", "", 8, "", "", GetRoleByNo("curoleuser", "1"), .T., "Jadwal Pengiriman")
INSERT INTO curMenu VALUES ("ITEM", 4, "Marketing", "009", "", 1, "Surat Jalan", "", 9, "", "", GetRoleByNo("curoleuser", "1"), .T., "Surat Jalan")
INSERT INTO curMenu VALUES ("ITEM", 4, "Marketing", "010", "", 1, "Timbangan Masuk & Keluar", "", 10, "", "", GetRoleByNo("curoleuser", "1"), .T., "Timbangan Masuk & Keluar")
INSERT INTO curMenu VALUES ("ITEM", 4, "Marketing", "011", "", 1, "Tracking Pengiriman", "", 11, "", "", GetRoleByNo("curoleuser", "1"), .T., "Tracking Pengiriman")
INSERT INTO curMenu VALUES ("ITEM", 4, "Marketing", "012", "", 1, "Invoice", "", 12, "", "", GetRoleByNo("curoleuser", "1"), .T., "Invoice")
INSERT INTO curMenu VALUES ("ITEM", 4, "Marketing", "013", "", 1, "Pembayaran Customer", "", 13, "", "", GetRoleByNo("curoleuser", "1"), .T., "Pembayaran Customer")
INSERT INTO curMenu VALUES ("ITEM", 4, "Marketing", "014", "", 1, "Harga Kontrak", "", 14, "", "", GetRoleByNo("curoleuser", "1"), .T., "Harga Kontrak")
INSERT INTO curMenu VALUES ("ITEM", 4, "Marketing", "015", "", 1, "Harga Spot", "", 15, "", "", GetRoleByNo("curoleuser", "1"), .T., "Harga Spot")


INSERT INTO curMenu VALUES ("ITEM", 5, "Purchasing", "001", "", 1, "Purchase Request", "", 1, "", "", GetRoleByNo("curoleuser", "1"), .T., "Purchase Request")
INSERT INTO curMenu VALUES ("ITEM", 5, "Purchasing", "002", "", 1, "Purchase Order", "", 2, "", "", GetRoleByNo("curoleuser", "1"), .T., "Purchase Order")
INSERT INTO curMenu VALUES ("ITEM", 5, "Purchasing", "003", "", 1, "Penerimaan Barang", "", 3, "", "", GetRoleByNo("curoleuser", "1"), .T., "Penerimaan Barang")
INSERT INTO curMenu VALUES ("ITEM", 5, "Purchasing", "004", "", 1, "Invoice Pembelian", "", 4, "", "", GetRoleByNo("curoleuser", "1"), .T., "Invoice Pembelian")
INSERT INTO curMenu VALUES ("ITEM", 5, "Purchasing", "005", "", 1, "Monitoring Pembelian", "", 5, "", "", GetRoleByNo("curoleuser", "1"), .T., "Monitoring Pembelian")
INSERT INTO curMenu VALUES ("ITEM", 5, "Purchasing", "006", "", 1, "Retur Pembelian", "", 6, "", "", GetRoleByNo("curoleuser", "1"), .T., "Retur Pembelian")

INSERT INTO curMenu VALUES ("ITEM", 6, "Finance", "001", "", 1, "Kas & Bank", "", 1, "", "", GetRoleByNo("curoleuser", "1"), .T., "Kas Dan Bank")
INSERT INTO curMenu VALUES ("ITEM", 6, "Finance", "002", "", 1, "Petty Cash", "", 2, "", "", GetRoleByNo("curoleuser", "1"), .T., "Petty Cash")
INSERT INTO curMenu VALUES ("ITEM", 6, "Finance", "003", "", 1, "Transfer Dana", "", 3, "", "", GetRoleByNo("curoleuser", "1"), .T., "Transfer Dana")
INSERT INTO curMenu VALUES ("ITEM", 6, "Finance", "004", "", 1, "Pembayaran Per Faktur", "", 4, "", "", GetRoleByNo("curoleuser", "1"), .T., "Pembayaran Per Faktur")
INSERT INTO curMenu VALUES ("ITEM", 6, "Finance", "005", "", 1, "Pembayaran Multi Faktur", "", 5, "", "", GetRoleByNo("curoleuser", "1"), .T., "Pembayaran Multi Faktur")
INSERT INTO curMenu VALUES ("ITEM", 6, "Finance", "006", "", 1, "Pembayaran Transfer", "", 6, "", "", GetRoleByNo("curoleuser", "1"), .T., "Pembayaran Transfer")
INSERT INTO curMenu VALUES ("ITEM", 6, "Finance", "007", "", 1, "Pembayaran QRIS", "", 7, "", "", GetRoleByNo("curoleuser", "1"), .T., "Pembayaran QRIS")
INSERT INTO curMenu VALUES ("ITEM", 6, "Finance", "008", "", 1, "Giro Keluar", "", 8, "", "", GetRoleByNo("curoleuser", "1"), .T., "Giro Keluar")
INSERT INTO curMenu VALUES ("ITEM", 6, "Finance", "009", "", 1, "Giro Masuk", "", 9, "", "", GetRoleByNo("curoleuser", "1"), .T., "Giro Masuk")
INSERT INTO curMenu VALUES ("ITEM", 6, "Finance", "010", "", 1, "Cash Flow Harian", "", 10, "", "", GetRoleByNo("curoleuser", "1"), .T., "Cash Flow Harian")
INSERT INTO curMenu VALUES ("ITEM", 6, "Finance", "011", "", 1, "Proyeksi Cash Flow", "", 11, "", "", GetRoleByNo("curoleuser", "1"), .T., "Proyeksi Cash Flow")
INSERT INTO curMenu VALUES ("ITEM", 6, "Finance", "012", "", 1, "Mutasi Kas Dan Bank", "", 12, "", "", GetRoleByNo("curoleuser", "1"), .T., "Mutasi Kas Dan Bank")

INSERT INTO curMenu VALUES ("ITEM", 7, "Akuntansi", "001", "", 1, "Jurnal Memorial", "", 1, "CALC", "", GetRoleByNo("curoleuser", "1"), .T., "Jurnal Memorial")
INSERT INTO curMenu VALUES ("ITEM", 7, "Akuntansi", "002", "", 1, "Penerimaan Kas & Bank", "", 2, "CALC", "", GetRoleByNo("curoleuser", "1"), .T., "Penerimaan Kas & Bank")
INSERT INTO curMenu VALUES ("ITEM", 7, "Akuntansi", "003", "", 1, "Pengeluaran Kas & Bank", "", 3, "CALC", "", GetRoleByNo("curoleuser", "1"), .T., "Pengeluaran Kas & Bank")
INSERT INTO curMenu VALUES ("ITEM", 7, "Akuntansi", "004", "", 1, "Rekonsiliasi Bank", "", 4, "CALC", "", GetRoleByNo("curoleuser", "1"), .T., "Rekonsiliasi Bank")
INSERT INTO curMenu VALUES ("ITEM", 7, "Akuntansi", "005", "", 1, "Mutasi Kas & Bank", "", 5, "CALC", "", GetRoleByNo("curoleuser", "1"), .T., "Mutasi Kas & Bank")
INSERT INTO curMenu VALUES ("ITEM", 7, "Akuntansi", "006", "", 1, "Kelompok Rekening", "", 6, "CALC", "", GetRoleByNo("curoleuser", "1"), .T., "Kelompok Rekening")
INSERT INTO curMenu VALUES ("ITEM", 7, "Akuntansi", "007", "", 1, "Klasifikasi Rekening", "", 7, "CALC", "", GetRoleByNo("curoleuser", "1"), .T., "Klasifikasi Rekening")
INSERT INTO curMenu VALUES ("ITEM", 7, "Akuntansi", "008", "", 1, "Data Rekening", "", 8, "CALC", "", GetRoleByNo("curoleuser", "1"), .T., "Data Rekening")

INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "001", "", 1, "Inventaris", "", 1, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Inventaris")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "002", "", 1, "Persediaan", "", 2, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Persediaan")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "003", "", 1, "Marketing", "", 3, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Marketing")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "004", "", 1, "Purchasing", "", 4, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Purchasing")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "005", "", 1, "Finance", "", 5, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Finance")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "006", "", 1, "Akuntansi", "", 6, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Akuntansi")

INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "A01", "001", 2, "Laporan Data Asset", "", 1, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Data Asset")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "A02", "001", 2, "Laporan Penjualan Asset", "", 2, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Penjualan Asset")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "B01", "002", 2, "Laporan Daftar Stock", "", 1, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Daftar Stock")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "B02", "002", 2, "Laporan Kartu Stock", "", 2, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Kartu Stock")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "C01", "003", 2, "Laporan Penjualan CPO", "", 1, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Penjualan CPO")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "C02", "003", 2, "Laporan Penjualan Kernel", "", 2, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Penjualan Kernel")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "C03", "003", 2, "Laporan Timbangan Masuk", "", 3, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Timbangan Masuk")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "C04", "003", 2, "Laporan Timbangan Keluar", "", 4, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Timbangan Keluar")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "D01", "004", 2, "Laporan Daftar Pembelian", "", 1, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Daftar Pembelian")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "D02", "004", 2, "Laporan Pembelian Per Faktur", "", 2, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Pembelian Per Faktur")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "D03", "004", 2, "Laporan Pembelian Per Barang", "", 3, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Pembelian Per Barang")		
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "E01", "005", 2, "Laporan Kas & Bank Harian", "", 1, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Kas & Bank Harian")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "E02", "005", 2, "Laporan Giro Masuk", "", 2, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Giro Masuk")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "E03", "005", 2, "Laporan Giro Keluar", "", 3, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Giro Keluar")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "F01", "006", 2, "Laporan Daftar Jurnal", "", 1, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Daftar Jurnal")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "F02", "006", 2, "Laporan Neraca Percobaan", "", 2, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Neraca Percobaan")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "F03", "006", 2, "Laporan Buku Besar", "", 3, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Buku Besar")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "F04", "006", 2, "Laporan Laba Rugi", "", 4, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Laba Rugi")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "F05", "006", 2, "Laporan Perubahan Modal", "", 5, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Perubahan Modal")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "F06", "006", 2, "Laporan Neraca Saldo", "", 6, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Neraca Saldo")
INSERT INTO curMenu VALUES ("ITEM", 8, "Laporan", "F07", "006", 2, "Laporan Cash Flow", "", 7, "CALC", "", GetRoleByNo("curoleuser", "1,2,3"), .T., "Laporan Cash Flow")

INDEX ON STR(group_id, 6) + tipe + STR(urut, 6) TAG urutan
