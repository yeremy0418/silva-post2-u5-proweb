package com.ejemplo.servlet;

import com.ejemplo.model.CarritoItem;
import com.ejemplo.model.Producto;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Collection;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/carrito")
public class CarritoServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String accion = req.getParameter("accion");

        HttpSession session = req.getSession();
        @SuppressWarnings("unchecked")
        Map<Integer, CarritoItem> carrito = (Map<Integer, CarritoItem>) session.getAttribute("carrito");
        if (carrito == null) {
            carrito = new LinkedHashMap<>();
            session.setAttribute("carrito", carrito);
        }

        if ("agregar".equals(accion) || accion == null || accion.isBlank()) {
            String idParam = req.getParameter("idProducto");
            if (idParam == null || idParam.isBlank()) {
                idParam = req.getParameter("productoId");
            }

            int cantidad = parseEntero(req.getParameter("cantidad"), 1);
            if (idParam != null && !idParam.isBlank()) {
                int idProd = Integer.parseInt(idParam);
                Producto prod = obtenerProducto(idProd);
                if (prod != null) {
                    int incremento = Math.max(1, cantidad);
                    carrito.merge(idProd, new CarritoItem(prod, incremento), (existing, nuevo) -> {
                        existing.setCantidad(existing.getCantidad() + nuevo.getCantidad());
                        return existing;
                    });
                }
            }
        } else if ("limpiar".equals(accion)) {
            carrito.clear();
        } else if ("confirmar".equals(accion)) {
            carrito.clear();
            req.getRequestDispatcher("/WEB-INF/views/confirmacion.jsp").forward(req, resp);
            return;
        }

        String destino = "verCarrito".equals(accion) ? "/carrito" : "/catalogo";
        resp.sendRedirect(req.getContextPath() + destino);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);

        @SuppressWarnings("unchecked")
        Map<Integer, CarritoItem> carrito = session != null
                ? (Map<Integer, CarritoItem>) session.getAttribute("carrito")
                : null;

        Collection<CarritoItem> items = carrito != null ? carrito.values() : Collections.emptyList();
        double total = items.stream().mapToDouble(CarritoItem::getSubtotal).sum();

        // Se publican ambos nombres para no romper vistas existentes.
        req.setAttribute("items", items);
        req.setAttribute("carrito", items);
        req.setAttribute("total", total);
        req.getRequestDispatcher("/WEB-INF/views/carrito.jsp").forward(req, resp);
    }

    private Producto obtenerProducto(int id) {
        Object catalogoObj = getServletContext().getAttribute("catalogo");
        if (!(catalogoObj instanceof List<?> lista)) {
            return null;
        }

        for (Object item : lista) {
            if (item instanceof Producto producto && producto.getId() == id) {
                return producto;
            }
        }
        return null;
    }

    private int parseEntero(String valor, int porDefecto) {
        if (valor == null || valor.isBlank()) {
            return porDefecto;
        }
        try {
            return Integer.parseInt(valor);
        } catch (NumberFormatException ex) {
            return porDefecto;
        }
    }
}
