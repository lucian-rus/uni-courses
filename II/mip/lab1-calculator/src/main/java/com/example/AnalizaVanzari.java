package com.example;

public class AnalizaVanzari {
    public static void main() {
        double[] vanzari = {149.99, 45.0, 312.50, 89.0, 520.0, 18.5, 95.0, 240.0};

        var total = calculeazaTotal(vanzari);
        System.out.println("Totalul vanzarii: " + total);

        var media = calculeazaMedia(vanzari);
        System.out.println("Media vanzarii: " + media);

        var nrComenziPestePrag = nrComenziPestePrag(vanzari, 300.0);
        System.out.println("Nr comenzi peste prag: " + nrComenziPestePrag);

        var minim = obtineMinim(vanzari);
        System.out.println("Minimul vanzarii: " + minim);

        var maxim = obtineMaxim(vanzari);
        System.out.println("Maximul vanzarii: " + maxim);

        aplicaSiAfiseazaCampanie(vanzari, 10.0);
    }

    public static double calculeazaTotal(double[] valori) {
        if (valori == null || valori.length == 0) {
            return 0.0;
        }

        var suma = 0d;

        for (var v : valori) {
            suma += v;
        }

        return suma;
    }

    public static double calculeazaMedia(double[] valori) {
        if (valori == null || valori.length == 0) {
            return 0.0;
        }

        var suma = calculeazaTotal(valori);

        return suma / valori.length;
    }

    public static int nrComenziPestePrag(double[] valori, double prag) {
        if (valori == null || valori.length == 0) {
            return 0;
        }

        var nr = 0;

        for (var v : valori) {
            if (v >= prag) {
                nr++;
            }
        }

        return nr;
    }

    public static double obtineMinim(double[] valori) {
        if (valori == null || valori.length == 0) {
            return Double.NaN;
        }

        var minim = Double.MAX_VALUE;

        for (var v : valori) {
            if (v < minim) {
                minim = v;
            }
        }

        return minim;
    }

    public static double obtineMaxim(double[] valori) {
        if (valori == null || valori.length == 0) {
            return Double.NaN;
        }

        var maxim = Double.MIN_VALUE;

        for (var v : valori) {
            if (v > maxim) {
                maxim = v;
            }
        }

        return maxim;
    }

    public static void aplicaSiAfiseazaCampanie(double[] valori, double procent) {
        if (valori == null || valori.length == 0) {
            return;
        }

        for (var v : valori) {
            var redus = v - (v * procent / 100d);
            System.out.print(redus + " ");
        }
        System.out.println();
    }
}
