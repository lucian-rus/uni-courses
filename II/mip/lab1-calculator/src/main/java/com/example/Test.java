import java.util.ArrayList;

public class Main {
    public static void main(String[] args) {
        Produs p1 = new Produs("Laptop", 4500.0);
        Produs p2 = new Produs("Mouse", 150.0);

        Comanda cmd = new Comanda(101, new ArrayList<>());
        cmd.adaugareProdus(p1);
        cmd.adaugareProdus(p2);

        cmd.setStatus(StatusComanda.EXPEDIATA);
        System.out.println("Timp livrare: " + cmd.getStatus().getTimpEstimativZile() + " zile");

        Discount discount = new DiscountProcentual(10); // Reducere de 10\%
        cmd.setDiscount(discount);

        System.out.println(cmd.genereazaChitanta());

        // Switch cu pattern matching
        String info = switch (discount) {
            case DiscountProcentual dp -> "Reducere de " + dp.getProcent() + "% aplicata.";
            case DiscountSumaFixa df -> "Reducere fixa de " + df.getSuma() + " lei aplicata.";
        };
        System.out.println("Info Discount: " + info);
    }
}