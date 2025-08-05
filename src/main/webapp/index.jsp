<html>
<head>
<title>HomePage</title>
 <style>
        body {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-color: #f4f4f4;
            font-family: Arial, sans-serif;
        }
        .container {
            text-align: center;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
        }
        p {
            font-size: 18px;
            font-weight: bold;
            color: #333;
        }
        input {
            width: 80%;
            padding: 8px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 16px;
        }
        button {
            background-color: blue;
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
        }
        button:hover {
            background-color: darkblue;
        }
    </style>
</head>
<body>
<%
String error=(String)request.getAttribute("error");
if(error!=null){
	out.println("<p style='color:red'>"+error+"</p>");
}
%>
<div class="container">
<form action="BookSearchController" method="get">
<p >Enter subject name</p>
<input type ="text" name="subject" placeholder="Type a subject..." /><br><br>
<button type="submit" >Show Books</button>
</form></div>
</body>
</html>