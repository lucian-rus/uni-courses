package com.example;

import java.util.Scanner;

public class CalculatorComanda {
    public static void main(String[] args) {
        var scanner = new Scanner(System.in);

        System.out.println("--- eShop: Modul calcul factura ---");
        System.out.println("subtotal cos (ron): ");
        var subtotal = scanner.nextDouble();

        System.out.println("categorie client (S - standard/P - premium/V - vip): ");
        var tip_client = scanner.next().toUpperCase().charAt(0);

        System.out.println("cupon de reducere (true/false): ");
        var cupon = scanner.nextBoolean();

        System.out.println(subtotal);
        scanner.close();

        var discount = switch (tip_client) {
            case 'S' -> 0.0;
            case 'P' -> 5.0;
            case 'V' -> 10.0;

            default -> {
                System.out.println("cat invalida!");
                yield 0.0;
            }
        };

        var livrare = switch (tip_client) {
            case 'S' -> (subtotal > 250.0) ? 0.0 : 20.0;
            case 'P' -> {
                if (subtotal > 150.0) {
                    yield 0.0;
                } else {
                    yield 10.0;
                }
            }
            case 'V' -> 0;

            default -> (subtotal > 250.0) ? 0.0 : 20.0;
        };

        var reducere = subtotal * (discount / 100.0);
        var subtotalDupaDiscount = subtotal - reducere;
        var subtotalDupaCupon = cupon ? subtotalDupaDiscount - 15.0 : subtotalDupaDiscount;

        System.out.println("subtotal: " + subtotal);
        System.out.println("subtotal dupa discount: " + subtotalDupaDiscount);
        System.out.println("subtotal dupa cupon: " + subtotalDupaCupon);
        System.out.println("cost cu livrare: " + (subtotalDupaCupon + livrare));
    }
}
