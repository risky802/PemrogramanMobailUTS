import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:uts/main.dart';

void main() {
  testWidgets(
      'Menampilkan menu Warung Bu Lilik dan menghitung pesanan mulai dari 0',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Verifikasi halaman Home Menu Warung Bu Lilik
    expect(find.text('Warung\nBu Lilik'), findsOneWidget);
    expect(find.text('Nasi Pecel'), findsOneWidget);
    expect(find.text('Nasi Rawon'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Es Jeruk'), 200.0);
    expect(find.text('Soto'), findsOneWidget);
    expect(find.text('Es Teh'), findsOneWidget);
    expect(find.text('Es Jeruk'), findsOneWidget);

    // Navigasi ke Pesanan (Kosong) via ikon tas di header
    await tester.tap(find.byIcon(Icons.shopping_bag_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Keranjang masih kosong'), findsOneWidget);
    expect(find.text('Rp.0'), findsOneWidget);

    // Kembali ke Home Menu
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    // Navigasi ke Pesanan via tombol Pesan Sekarang
    await tester.tap(find.text('Pesan Sekarang'));
    await tester.pumpAndSettle();

    // Semua jumlah menu awalnya 0 dan total Rp. 0
    expect(find.text('Pesanan'), findsOneWidget);
    expect(find.text('Rp. 0'), findsOneWidget);
    expect(find.byKey(const Key('qty_0')), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const Key('qty_0'))).data,
      '0',
    );

    // Tambah +1 Nasi Pecel (15000) dan +1 Nasi Rawon (17000)
    await tester.tap(find.byKey(const Key('tambah_0')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('tambah_1')));
    await tester.pump();

    // Gulir dan tambah +1 Es Teh (5000)
    await tester.scrollUntilVisible(find.byKey(const Key('tambah_3')), 200.0);
    await tester.tap(find.byKey(const Key('tambah_3')));
    await tester.pump();

    expect(find.text('Rp. 37000'), findsOneWidget);

    // Navigasi ke Pembayaran Berhasil
    await tester.tap(find.text('Bayar Sekarang'));
    await tester.pumpAndSettle();

    expect(find.text('Total bayar : Rp 37000 (3 item)'), findsOneWidget);

    // Kembali ke halaman awal
    await tester.tap(find.text('Kembali'));
    await tester.pumpAndSettle();

    expect(find.text('Warung\nBu Lilik'), findsOneWidget);
  });
}
