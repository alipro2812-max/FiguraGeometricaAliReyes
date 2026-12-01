<%-- 
    Document   : index
    Created on : 30 nov. 2026, 7:20:32 p. m.
    Author     : alira
--%>

<%-- index.jsp: formulario de captura de datos (hasta 4 valores numéricos) --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
     <meta charset="UTF-8">
     <title>Figuras Geométricas</title>
     <link rel="stylesheet" href="Css/estilos.css">
    </head>
    <body>
        <div class="contenedor">
            <h1>Figuras Geométricas</h1>

            <%-- Se encarga de envía los datos por POST a procesarFigura.jsp --%>
            <form method="post" action="procesarFigura.jsp">
                <fieldset>
                    <legend>Ingrese los valores</legend>

                    <%-- Los campos pueden quedar vacíos: se usan 1, 3 o 4 --%>
                    <label>Valor 1:</label>
                    <input type="number" step="any" name="v1">

                    <label>Valor 2:</label>
                    <input type="number" step="any" name="v2">

                    <label>Valor 3:</label>
                    <input type="number" step="any" name="v3">

                    <label>Valor 4:</label>
                    <input type="number" step="any" name="v4">
                </fieldset>

                <div class="botones">
                    <button type="submit">Calcular</button>
                </div>
            </form>
        </div>
    </body>
</html>