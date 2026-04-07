package com.knapsack;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/KnapsackServlet")
public class KnapsackServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        
        // Ensure "items" list exists in session
        @SuppressWarnings("unchecked")
        List<Item> items = (List<Item>) session.getAttribute("items");
        if (items == null) {
            items = new ArrayList<>();
            // Populate sample data if brand new
            items.add(new Item(1, "Platinum", 800, 15));
            items.add(new Item(2, "Gold", 500, 10));
            items.add(new Item(3, "Diamond", 900, 25));
            items.add(new Item(4, "Silver", 300, 20));
            items.add(new Item(5, "Bronze", 150, 30));
            session.setAttribute("items", items);
            session.setAttribute("idCounter", 6);
        }
        
        // Remove previous result if any action other than solve occurs
        session.removeAttribute("result");
        session.removeAttribute("capacity");
        session.removeAttribute("errorMsg");
        
        String action = request.getParameter("action");
        if (action == null) {
            response.sendRedirect("index.jsp#visualizer");
            return;
        }

        try {
            switch (action) {
                case "add":
                    String name = request.getParameter("name");
                    String valStr = request.getParameter("value");
                    String wtStr = request.getParameter("weight");
                    
                    if (name != null && !name.trim().isEmpty() && valStr != null && wtStr != null) {
                        try {
                            double value = Double.parseDouble(valStr);
                            double weight = Double.parseDouble(wtStr);
                            if (value > 0 && weight > 0) {
                                Integer idCounter = (Integer) session.getAttribute("idCounter");
                                if (idCounter == null) idCounter = 1;
                                
                                items.add(new Item(idCounter, name.trim(), value, weight));
                                session.setAttribute("idCounter", idCounter + 1);
                            } else {
                                session.setAttribute("errorMsg", "Value and weight must be greater than 0");
                            }
                        } catch (NumberFormatException e) {
                            session.setAttribute("errorMsg", "Invalid number format for value or weight");
                        }
                    }
                    break;
                    
                case "delete":
                    String idStr = request.getParameter("id");
                    if (idStr != null) {
                        int id = Integer.parseInt(idStr);
                        items.removeIf(item -> item.getId() == id);
                    }
                    break;
                    
                case "clear":
                    items.clear();
                    break;
                    
                case "solve":
                    String capStr = request.getParameter("capacity");
                    if (capStr != null && !capStr.isEmpty()) {
                        try {
                            double capacity = Double.parseDouble(capStr);
                            if (capacity > 0) {
                                session.setAttribute("capacity", capacity);
                                if (items.isEmpty()) {
                                    session.setAttribute("errorMsg", "Add at least one resource");
                                } else {
                                    KnapsackResult result = KnapsackSolver.solve(items, capacity);
                                    session.setAttribute("result", result);
                                }
                            } else {
                                session.setAttribute("errorMsg", "Capacity must be greater than 0");
                            }
                        } catch (NumberFormatException e) {
                            session.setAttribute("errorMsg", "Invalid capacity format");
                        }
                    }
                    break;
            }
        } catch (Exception e) {
            session.setAttribute("errorMsg", "An unexpected error occurred: " + e.getMessage());
        }
        
        // Redirect completely wipes POST payload
        response.sendRedirect("index.jsp#visualizer");
    }
}
