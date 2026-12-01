<%-- 
    Document   : Figurita
    Created on : 30 nov. 2026, 6:20:58 p. m.
    Author     : alira
--%><%-- procesarFigura.jsp: recibe los valores, identifica la figura, calcula y muestra el resultado --%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>

<%
    
    
    // Primero  se reciben los  datos del formulario 
    // Llegan como texto (String). Si el campo está vacío llega "" o null.
   
    String[] campos = {
        request.getParameter("v1"),
        request.getParameter("v2"),
        request.getParameter("v3"),
        request.getParameter("v4")
    };

    // Aqui guardamos solo los campos que tengan un número válido
    ArrayList<Double> valores = new ArrayList<>();

    // Variables para el resultado final
    String error = "";   // si queda vacío, no hubo error
    String figura = "";  // nombre de la figura detectada
    ArrayList<String> resultados = new ArrayList<>();  // líneas a mostrar en pantalla
    
    // Para mostrar una imagen al final 
     String imagen = "";  

    // Despues toca validar y filtrar losdatos obtenidos 
    for (String c : campos) {
        // Se ingoran los campos vacíos
        if (c != null && !c.trim().isEmpty()) {
            try {
                double n = Double.parseDouble(c.trim()); // texto a número
                if (n <= 0) {
                    error = "Todos los valores deben ser mayores que cero.";
                } else {
                    valores.add(n); // Se guarda
                }
            } catch (NumberFormatException e) {
                error = "Solo se permiten valores numéricos.";
            }
        }
    }

    // Despues de validar toca decidir que figura da dependiendo de la cantidad de los valores
    if (error.isEmpty()) {
        int cantidad = valores.size();

        if (cantidad == 1) {
            // circulo:un valor, es el radio
            double r = valores.get(0);
            figura = "Círculo";
            imagen = "circulo.png";
            resultados.add("Radio: " + r);
            resultados.add("Diámetro: " + (2 * r)); // como nos dijo en el enunciado 2 × radio
            resultados.add("Circunferencia: " + String.format("%.2f", 2 * Math.PI * r)); // 2 × π × radio
            resultados.add("Área: " + String.format("%.2f", Math.PI * r * r)); // π × radio²

        } else if (cantidad == 3) {
            // Triangulo: tres lados
            double a = valores.get(0);
            double b = valores.get(1);
            double c = valores.get(2);

            // Desigualdad triangular: cada lado debe ser menor que la suma de los otros dos
            if (a < b + c && b < a + c && c < a + b) {
                // Clasificación según lados iguales
                if (a == b && b == c) {
                    figura = "Triángulo Equilátero";// tres lados iguales
                    imagen = "triangulo_equilatero.png";
                } else if (a == b || b == c || a == c) {
                    figura = "Triángulo Isósceles";// dos lados iguales
                    imagen = "triangulo_isosceles.png";
                } else {
                    figura = "Triángulo Escaleno"; // todos diferentes
                    imagen = "triangulo_escaleno.png";
                }
                // Fórmula de Herón: s = (a+b+c)/2 ; área = √(s(s-a)(s-b)(s-c))
                double s = (a + b + c) / 2;
                double area = Math.sqrt(s * (s - a) * (s - b) * (s - c));
                resultados.add("Lados: " + a + ", " + b + ", " + c);
                resultados.add("Área: " + String.format("%.2f", area));
            } else {
                error = "Los valores no forman un triángulo válido.";
            }

        } else if (cantidad == 4) {
            // EL Cuadrado o el rectangulo
            // Ordenamos para que no importe en qué cajita escribieron cada número
            Collections.sort(valores);
            double l0 = valores.get(0);
            double l1 = valores.get(1);
            double l2 = valores.get(2);
            double l3 = valores.get(3);

            if (l0 == l1 && l1 == l2 && l2 == l3) {
                // Cuatro lados iguales
                figura = "Cuadrado";
                imagen = "cuadrado.png";
                resultados.add("Lado: " + l0);
                resultados.add("Perímetro: " + (l0 * 4));   // lado × 4
                resultados.add("Área: " + (l0 * l0)); // lado²
            } else if (l0 == l1 && l2 == l3) {
                // Dos pares iguales (ya ordenados quedan juntos)
                double base = l0;
                double altura = l2;
                figura = "Rectángulo";
                imagen = "rectangulo.png";
                resultados.add("Base: " + base);
                resultados.add("Altura: " + altura);
                resultados.add("Perímetro: " + (2 * (base + altura)));// 2 × (base + altura)
                resultados.add("Área: " + (base * altura));// base × altura
            } else {
                error = "Los cuatro valores no forman un cuadrado ni un rectángulo.";
            }

        } else {
            // 0, 2 o más de 4 valores no corresponde a ninguna figura
            error = "Cantidad de valores no válida. Ingrese 1 (círculo), 3 (triángulo) o 4 (cuadrado/rectángulo).";
        }
    }
    
%>

<%-- ahora hacemos la en este mismo archivo una funcion html para mostra el resultado --%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Resultado</title>
        <link rel="stylesheet" href="Css/estilos.css">
    </head>
    <body>
        <div class="contenedor">
            <h1>Resultado</h1>

            <fieldset>
                <legend>Resultado</legend>

                <%-- Si hay error lo mostramos; si no, mostramos la figura y sus cálculos --%>
                <% if (!error.isEmpty()) { %>
                    <p class="error"><%= error %></p>
                <% } else { %>
                    <h2><%= figura %></h2>
<img class="figura-img"
     src="<%= request.getContextPath() %>/imagenes/<%= imagen %>"
     alt="<%= figura %>">
                    <ul>
                        <% for (String linea : resultados) { %>
                            <li><%= linea %></li>
                        <% } %>
                    </ul>
                <% } %>
            </fieldset>

            <div class="botones">
                <a class="boton boton-claro" href="index.jsp">Volver</a>
            </div>
        </div>
    </body>
</html>