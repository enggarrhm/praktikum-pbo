package com.enggar.unguided.gd3;

import java.util.InputMismatchException;
import java.util.Scanner;

public class PatunganBayar {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.print("Masukkan total bayar: ");

        try {
            int totalBayar = sc.nextInt();
            System.out.print("Masukkan jumlah orang: ");
            int jumlahOrang = sc.nextInt();

            int perOrang = totalBayar / jumlahOrang;
            System.out.println("Biaya per orang: Rp " + perOrang);
        } catch (ArithmeticException e) {
            System.out.println("Error: Jumlah orang tidak boleh nol.");
        } catch (InputMismatchException e) {
            System.out.println("Error: Masukkan nominal dan jumlah orang dalam angka.");
        } finally {
            System.out.println("Transaksi kasir selesai.");
        }

        sc.close();
    }
}
