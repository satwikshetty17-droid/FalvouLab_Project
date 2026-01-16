package com.FlavourLab.servelet;

import java.io.IOException;

import com.FlavourLab.dao.impl.MenuItemDAOImpl;
import com.FlavourLab.model.Cart;
import com.FlavourLab.model.CartItem;
import com.FlavourLab.model.MenuItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;



	@Override
	protected  void doGet(HttpServletRequest req,HttpServletResponse resp)throws ServletException,IOException {
		HttpSession session=req.getSession();
		
		Cart cart=(Cart)session.getAttribute("cart");
		
		Integer oldRestaurantId=(Integer)session.getAttribute("oldRestaurantId");
		
		int restaurantId=Integer.parseInt(req.getParameter("restaurantId"));
		
		if(cart == null || oldRestaurantId != restaurantId ) {
			
			
			 cart=new Cart();
			 
			 
			 session.setAttribute("cart", cart);
			 session.setAttribute("oldRestaurantId", restaurantId);
			 
		 
		}
		
		String action=req.getParameter("action");
		
		if(action.equals("add")) {
			
			addItemToCart(req,cart);
		}else if(action.equals("update")) {
		
			updateItemOfCart(req,cart);
		
		
	}else if(action.equals("remove")) {
		
		deleteItemFromCart(req,cart);
	
	
}
	resp.sendRedirect("cart.jsp");
		
		
	}

	
	
	private void addItemToCart(HttpServletRequest req, Cart cart) {
		
		int itemId=Integer.parseInt(req.getParameter("itemId"));
		int quantity=Integer.parseInt(req.getParameter("quantity"));
		
		MenuItemDAOImpl menuDAOImpl=new MenuItemDAOImpl();
		
		MenuItem menu=menuDAOImpl.getMenuItemById(itemId);
		
		String itemName=menu.getName();
		double itemPrice = menu.getPrice();
		
		CartItem cartItem=new CartItem(itemId,itemName,quantity,itemPrice);
		
		cart.addItem(cartItem);
			
		
	}
	private void updateItemOfCart(HttpServletRequest req, Cart cart) {
		
int	itemId=Integer.parseInt(req.getParameter("itemId"));
int	quantity=Integer.parseInt(req.getParameter("quantity"));	
		
		
		cart.updateItem(itemId, quantity);
			
	}
	
	private void deleteItemFromCart(HttpServletRequest req, Cart cart) {
		
		int	itemId=Integer.parseInt(req.getParameter("itemId"));
		cart.removeItem(itemId);
	}
		}