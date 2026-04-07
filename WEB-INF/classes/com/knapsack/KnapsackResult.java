package com.knapsack;

import java.util.List;

public class KnapsackResult {
    private List<KnapsackResultItem> items;
    private double totalValue;
    private double weightUsed;

    public KnapsackResult(List<KnapsackResultItem> items, double totalValue, double weightUsed) {
        this.items = items;
        this.totalValue = totalValue;
        this.weightUsed = weightUsed;
    }

    public List<KnapsackResultItem> getItems() { return items; }
    public double getTotalValue() { return totalValue; }
    public double getWeightUsed() { return weightUsed; }
}
