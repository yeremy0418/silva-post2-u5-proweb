<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Carrito</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
<div class="contenedor">
    <h1>Carrito de Compras</h1>

    <table>
        <thead>
        <tr>
            <th>Producto</th>
            <th>Cantidad</th>
            <th>Precio Unitario</th>
            <th>Subtotal</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="item" items="${carrito}">
            <tr>
                <td>${item.producto.nombre}</td>
                <td>${item.cantidad}</td>
                <td>$ ${item.producto.precio}</td>
                <td>$ ${item.subtotal}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <p class="total">Total: $ ${total}</p>

    <form method="post" action="${pageContext.request.contextPath}/carrito">
        <input type="hidden" name="accion" value="confirmar">
        <button type="submit">Confirmar pedido</button>
    </form>

    <a class="boton" href="${pageContext.request.contextPath}/catalogo">Volver al catalogo</a>
</div>
</body>
</html>
