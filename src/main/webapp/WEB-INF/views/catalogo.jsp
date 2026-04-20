<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Catalogo</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
<div class="contenedor">
    <h1>Catalogo de Productos</h1>

    <form method="get" action="${pageContext.request.contextPath}/catalogo" class="filtros">
        <input type="text" name="q" value="${busqueda}" placeholder="Buscar producto...">
        <select name="cat">
            <option value="">Todas las categorias</option>
            <c:forEach var="cat" items="${categorias}">
                <option value="${cat}" ${cat == catActual ? 'selected' : ''}>${cat}</option>
            </c:forEach>
        </select>
        <button type="submit">Buscar</button>
        <a class="boton" href="${pageContext.request.contextPath}/carrito">Ver carrito</a>
    </form>

    <table>
        <thead>
        <tr>
            <th>Nombre</th>
            <th>Categoria</th>
            <th>Precio</th>
            <th>Stock</th>
            <th></th>
        </tr>
        </thead>
        <tbody>
        <c:choose>
            <c:when test="${empty productos}">
                <tr>
                    <td colspan="5">No se encontraron productos.</td>
                </tr>
            </c:when>
            <c:otherwise>
                <c:forEach var="p" items="${productos}">
                    <tr>
                        <td>${p.nombre}</td>
                        <td>${p.categoria}</td>
                        <td><fmt:formatNumber value="${p.precio}" type="currency" currencySymbol="$"/></td>
                        <td>${p.stock}</td>
                        <td>
                            <form method="post" action="${pageContext.request.contextPath}/carrito">
                                <input type="hidden" name="accion" value="agregar">
                                <input type="hidden" name="idProducto" value="${p.id}">
                                <button type="submit">+ Carrito</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </c:otherwise>
        </c:choose>
        </tbody>
    </table>
</div>
</body>
</html>
