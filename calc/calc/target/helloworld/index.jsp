<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
String aStr = request.getParameter("a");
String bStr = request.getParameter("b");
String op = request.getParameter("op");
String message = "";
if (aStr != null && bStr != null && op != null) {
    aStr = aStr.trim();
    bStr = bStr.trim();
    if (aStr.isEmpty() || bStr.isEmpty()) {
        message = "Please enter both numbers.";
    } else {
        try {
            double a = Double.parseDouble(aStr);
            double b = Double.parseDouble(bStr);
            double res;
            switch (op) {
                case "add": res = a + b; message = a + " + " + b + " = " + res; break;
                case "sub": res = a - b; message = a + " - " + b + " = " + res; break;
                case "mul": res = a * b; message = a + " × " + b + " = " + res; break;
                case "div":
                    if (b == 0) {
                        message = "Warning: division by zero";
                    } else {
                        res = a / b;
                        message = a + " ÷ " + b + " = " + res;
                    }
                    break;
                default:
                    message = "Unknown operation.";
            }
        } catch (NumberFormatException e) {
            message = "Invalid number format. Use plain digits, e.g. 12 or 3.14.";
        }
    }
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <title>Calculator</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 2rem; }
        .calc { max-width: 400px; margin: auto; }
        label { display: block; margin-top: 0.5rem; }
        input[type="text"] { width: 100%; padding: 0.4rem; box-sizing: border-box; }
        select { width: 100%; padding: 0.4rem; box-sizing: border-box; margin-top: 0.4rem; }
        button { margin-top: 0.8rem; padding: 0.5rem 1rem; }
        .result { margin-top: 1rem; padding: 0.6rem; background:#f3f3f3; border-radius:4px; }
    </style>
</head>
<body>
<div class="calc">
    <h2>Simple Calculator</h2>
    <form method="get" action="">
        <label for="a">Number A</label>
        <input id="a" name="a" type="text" value="<%= (aStr != null) ? aStr : "" %>" />

        <label for="b">Number B</label>
        <input id="b" name="b" type="text" value="<%= (bStr != null) ? bStr : "" %>" />

        <label for="op">Operation</label>
        <select id="op" name="op">
            <option value="add"  <%= "add".equals(op) ? "selected" : "" %>>Add</option>
            <option value="sub"  <%= "sub".equals(op) ? "selected" : "" %>>Subtract</option>
            <option value="mul"  <%= "mul".equals(op) ? "selected" : "" %>>Multiply</option>
            <option value="div"  <%= "div".equals(op) ? "selected" : "" %>>Divide</option>
        </select>

        <button type="submit">Calculate</button>
    </form>

    <div class="result">
        <strong>Result:</strong>
        <div><%= (message.isEmpty() ? "—" : message) %></div>
    </div>
</div>
</body>
</html>