package com.knapsack;

import java.io.Serializable;

public class Item implements Serializable {
    private int id;
    private String name;
    private double value;
    private double weight;

    public Item(int id, String name, double value, double weight) {
        this.id = id;
        this.name = name;
        this.value = value;
        this.weight = weight;
    }

    public int getId() { return id; }
    public String getName() { return name; }
    public double getValue() { return value; }
    public double getWeight() { return weight; }
    public double getRatio() { return value / weight; }
}
