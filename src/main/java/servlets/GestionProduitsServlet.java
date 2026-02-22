package servlets;

import beans.Produit;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/GestionProduitsServlet")
public class GestionProduitsServlet extends HttpServlet {

    private List<Produit> listeProduits;

    @Override
    public void init() {
        listeProduits = new ArrayList<>();
        listeProduits.add(new Produit(1, "PC Portable", 7500));
        listeProduits.add(new Produit(2, "Souris", 150));
        listeProduits.add(new Produit(3, "Clavier", 300));
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("produits", listeProduits);
        request.getRequestDispatcher("listeProduits.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {

            if ("ajouter".equals(action)) {
                int id = Integer.parseInt(request.getParameter("idProduit"));
                String nom = request.getParameter("nomProduit");
                double prix = Double.parseDouble(request.getParameter("prixProduit"));

                listeProduits.add(new Produit(id, nom, prix));
            }

            if ("supprimer".equals(action)) {
                int id = Integer.parseInt(request.getParameter("idProduit"));
                listeProduits.removeIf(p -> p.getIdProduit() == id);
            }

        } catch (Exception e) {
            request.setAttribute("erreur", "Erreur : " + e.getMessage());
        }

        response.sendRedirect("GestionProduitsServlet");
    }
}