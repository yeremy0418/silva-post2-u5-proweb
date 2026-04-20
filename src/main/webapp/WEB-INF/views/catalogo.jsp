<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Catalogo de Productos</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
<div class="contenedor">
    <h1>Catalogo de Productos</h1>

    <form method="get" action="${pageContext.request.contextPath}/catalogo" class="filtros">
        <input type="text" name="q" placeholder="Buscar por nombre" value="${busqueda}">
        <select name="cat">
            <option value="">Todas las categorias</option>
            <c:forEach var="cat" items="${categorias}">
                <option value="${cat}" ${cat == catActual ? 'selected' : ''}>${cat}</option>
            </c:forEach>
        </select>
        <button type="submit">Buscar</button>
    </form>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Nombre</th>
            <th>Categoria</th>
            <th>Precio</th>
            <th>Accion</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="p" items="${productos}">
            <tr>
                <td>${p.id}</td>
                <td>${p.nombre}</td>
                <td>${p.categoria}</td>
                <td>$ ${p.precio}</td>
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/carrito">
                        <input type="hidden" name="accion" value="agregar">
                        <input type="hidden" name="idProducto" value="${p.id}">
                        <input type="number" name="cantidad" value="1" min="1">
                        <button type="submit">Agregar</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <a class="boton" href="${pageContext.request.contextPath}/carrito">Ver carrito</a>
</div>
</body>
</html>
