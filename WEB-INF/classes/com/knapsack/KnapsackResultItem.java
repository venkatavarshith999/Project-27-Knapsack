package com.knapsack;

import com.knapsack.Item;

public class KnapsackResultItem {
    private Item originItem;
    private double fraction;
    private double valueAdded;
    private double weightUsed;
    private String status;

    public KnapsackResultItem(Item originItem, double fraction, double valueAdded, double weightUsed, String status) {
        this.originItem = originItem;
        this.fraction = fraction;
        this.valueAdded = valueAdded;
        this.weightUsed = weightUsed;
        this.status = status;
    }

    public Item getOriginItem() { return originItem; }
    public double getFraction() { return fraction; }
    public double getValueAdded() { return valueAdded; }
    public double getWeightUsed() { return weightUsed; }
    public String getStatus() { return status; }
}
