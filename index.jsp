<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>calculator</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <h1>WELCOME TO MATH.X</h1>
    <div class="calculator">
        <h3>CALCULATOR</h3>
        <form action="index.jsp" method="post">
            <label>Enter your first Number:</label>
            <input type="number" name="num1" required>
            <label>Enter your second Number:</label>
            <input type="number" name="num2" required>
            <label>Select Options:</label>
            <select name="op">
                <option value="0"></option>
                <option value="1">Addition</option>
                <option value="2">Substaction</option>
                <option value="3">Multiplication</option>
                <option value="4">Division</option>
                <option value="5">Modulus</option>
            </select>
            <br>
            <button type="submit">Calculat</button>
            <button type="reset">Clear</button>
        </form>
            
    </div>
    <%
    String nume=request.getParameter("num1");
    String nume1=request.getParameter("num2");
    String op2=request.getParameter("op");
    
    if(nume!=null&&nume1!=null&&op2!=null){

        Integer num=Integer.parseInt(nume);
    Integer num1=Integer.parseInt(nume1);
    Integer op=Integer.parseInt(op2);

        int result=0;
        switch(op){
            case 1: result=num+num1;
                  break;
            case 2: result=num-num1;
               break;
            case 3: result=num*num1;
            break;
            case 4:result=num/num1;
            break;
            case 5:result=num%num1;
            break;
            default:out.println("Please choose the above Option:");
            break;

        }
        out.println("<h4>Result is:"+result+"</h4>");
    }
    %>
</body>
</html>