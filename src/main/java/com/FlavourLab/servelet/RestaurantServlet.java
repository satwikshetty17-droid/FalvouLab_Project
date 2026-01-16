package com.FlavourLab.servelet;

import java.io.IOException;
import java.util.List;

import com.FlavourLab.dao.RestaurantDAO;
import com.FlavourLab.dao.impl.RestaurantDAOImpl;
import com.FlavourLab.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/restaurant")
public class RestaurantServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        RestaurantDAO restaurantDAO = new RestaurantDAOImpl();
        List<Restaurant> allRestaurants = restaurantDAO.getAllRestaurants();

        if (allRestaurants != null) {
            for (Restaurant restaurant : allRestaurants) {
                System.out.println(restaurant);
            }
        } else {
            System.out.println("No restaurants found or DB error");
        }

        req.setAttribute("allRestaurants", allRestaurants);

        RequestDispatcher rd = req.getRequestDispatcher("restaurant.jsp");
        rd.forward(req, resp);
    }
}
