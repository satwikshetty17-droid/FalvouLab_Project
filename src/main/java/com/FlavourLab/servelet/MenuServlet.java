 package com.FlavourLab.servelet;

import java.io.IOException;

import com.FlavourLab.dao.impl.MenuItemDAOImpl;
import com.FlavourLab.model.MenuItem;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/menu")
public class MenuServlet extends HttpServlet{

	
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
	protected  void doGet(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException {
		int restaurantId=Integer.parseInt(req.getParameter("restaurantId"));
    	MenuItemDAOImpl menuItemDAOImpl=new MenuItemDAOImpl();
    	List<MenuItem> allMenusByRestaurant=menuItemDAOImpl.getMenuItemsByRestaurant(restaurantId);
    	for(MenuItem menuItem :allMenusByRestaurant) {
    		System.out.println(menuItem);

	}
    	req.setAttribute("allMenusByRestaurant", allMenusByRestaurant);
		RequestDispatcher rd=req.getRequestDispatcher("menu.jsp");
		rd.forward(req, resp);

    }
}