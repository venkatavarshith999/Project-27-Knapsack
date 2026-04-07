package com.knapsack;

import java.util.*;

public class KnapsackSolver {

    public static KnapsackResult solve(List<Item> inputItems, double capacity) {
        // Create a modifiable copy to sort
        List<Item> sortedItems = new ArrayList<>(inputItems);
        
        // Sort items by ratio descending
        sortedItems.sort((a, b) -> Double.compare(b.getRatio(), a.getRatio()));
        
        List<KnapsackResultItem> results = new ArrayList<>();
        double totalValue = 0;
        double remaining = capacity;
        
        for (Item item : sortedItems) {
            if (remaining <= 0) {
                // Knapsack is full, skip remaining
                results.add(new KnapsackResultItem(item, 0, 0, 0, "skipped"));
                continue;
            }
            
            if (item.getWeight() <= remaining) {
                // Item fits entirely
                results.add(new KnapsackResultItem(item, 1.0, item.getValue(), item.getWeight(), "full"));
                totalValue += item.getValue();
                remaining -= item.getWeight();
            } else {
                // Item partial fit
                double fraction = remaining / item.getWeight();
                double fractionalValue = fraction * item.getValue();
                results.add(new KnapsackResultItem(item, fraction, fractionalValue, remaining, "partial"));
                totalValue += fractionalValue;
                remaining = 0;
            }
        }
        
        double weightUsed = capacity - remaining;
        return new KnapsackResult(results, totalValue, weightUsed);
    }
}
