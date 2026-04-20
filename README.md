# Catalogo Web con Carrito (Servlets + JSP)

Aplicacion Java Web desarrollada con Jakarta Servlets, JSP y JSTL.
Implementa un catalogo de productos con busqueda, filtro por categoria y carrito de compras en sesion.

## Requisitos

- Java 17
- Maven 3.9+
- Apache Tomcat 10.1+ o 11

## Estructura principal

- src/main/java/com/ejemplo/model: modelos de dominio
- src/main/java/com/ejemplo/servlet: logica de catalogo y carrito
- src/main/webapp/WEB-INF/views: vistas JSP
- capturas: evidencias de ejecucion

## Compilar y empaquetar

Desde la raiz del proyecto:

```bash
mvn clean package
```

Genera el artefacto WAR en:

- target/gestion-tareas-1.0-SNAPSHOT.war

## Despliegue en Tomcat

1. Copiar el WAR a la carpeta webapps de Tomcat.
2. Iniciar Tomcat.
3. Acceder a:

- http://localhost:8080/gestion-tareas/catalogo

## Flujos implementados

- GET /catalogo: muestra catalogo y aplica busqueda/filtro.
- POST /carrito accion=agregar: agrega producto y acumula cantidad.
- GET /carrito: muestra items, subtotales y total.
- POST /carrito accion=limpiar: vacia carrito y redirige a catalogo.
- POST /carrito accion=confirmar: confirma pedido y limpia carrito.

## Checkpoints y evidencias

1. Compilacion y despliegue en Tomcat:

![Compilacion y despliegue en Tomcat](capturas/compila_y_despliega_tomcat.png?v=2)

2. Catalogo con formulario y filtro:

![Catalogo con formulario y filtro](capturas/catalogo_6_productos_formulario_y_filtro.png?v=2)

3. Filtro por categoria:

![Filtro por categoria](capturas/filtro_categoria_perifericos.png?v=2)

4. Agregar producto al carrito (cantidad y subtotal):

![Agregar producto al carrito](capturas/agregar_carrito_cantidad_y_subtotal.png?v=2)

5. Mismo producto agregado dos veces incrementa cantidad a 2:

![Cantidad incrementada a 2](capturas/mismo_producto_incrementa_cantidad_2.png?v=2)

6. Confirmacion de pedido:

![Confirmacion de pedido](capturas/extra_confirmacion_pedido.png?v=2)

## Convenciones aplicadas

- Clases en PascalCase y metodos/variables en camelCase.
- Indentacion consistente en Java y JSP.
- Comentarios puntuales en logica no evidente.
- Sin codigo muerto en clases principales del laboratorio.

## Historial de commits

El repositorio mantiene commits descriptivos del progreso, incluyendo implementacion inicial, mejoras de modelos/servlets y cierre final de entrega.
