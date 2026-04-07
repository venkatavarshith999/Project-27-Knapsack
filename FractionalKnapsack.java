import java.util.*;

class Item {
    String name;
    int value;
    int weight;
    double ratio;

    Item(String name, int value, int weight) {
        this.name = name;
        this.value = value;
        this.weight = weight;
        this.ratio = (double) value / weight;
    }
}

public class FractionalKnapsack {

    public static void main(String[] args) {

        ArrayList<Item> items = new ArrayList<>();

        items.add(new Item("Platinum", 800, 15));
        items.add(new Item("Gold", 500, 10));
        items.add(new Item("Diamond", 900, 25));
        items.add(new Item("Silver", 300, 20));
        items.add(new Item("Bronze", 150, 30));

        int capacity = 50;

        Collections.sort(items, new Comparator<Item>() {
            public int compare(Item a, Item b) {
                if (b.ratio > a.ratio) {
                    return 1;
                } else if (b.ratio < a.ratio) {
                    return -1;
                }
                return 0;
            }
        });

        double totalValue = 0;
        int usedWeight = 0;

        System.out.println("Selected Items:");

        for (Item item : items) {

            if (capacity == 0) {
                break;
            }

            if (item.weight <= capacity) {
                System.out.println(item.name + " -> 100% Taken");
                totalValue += item.value;
                capacity -= item.weight;
                usedWeight += item.weight;
            } else {
                double fraction = (double) capacity / item.weight;
                System.out.println(item.name + " -> " + (fraction * 100) + "% Taken");
                totalValue += item.value * fraction;
                usedWeight += capacity;
                capacity = 0;
            }
        }

        System.out.println("\nMaximum Value = " + totalValue);
        System.out.println("Weight Used = " + usedWeight);
    }
}