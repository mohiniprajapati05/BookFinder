<html>
<head>
<title>Result Page</title>
 <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
        }

        h2 {
            color: #333;
            margin-top: 20px;
        }

        table {
            width: 60%;
            margin: 20px auto;
            border-collapse: collapse;
            box-shadow: 0 0 10px #aaa;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ccc;
        }

        th {
            background-color: #f5f5f5;
            color: #333;
        }

        tr:nth-child(even) {
            background-color: #fafafa;
        }
    </style>
</head>
<body>
<%
java.util.List<model.Book> bookList=(java.util.List<model.Book>)request.getAttribute("books");
out.println("<h2>Search Result</h2>");
if(bookList.isEmpty()){
	out.println("<p>No books found for the given subject</p>");
}else{
	out.println("<table");
	out.println("<tr><th>BookId</th><th>BookName</th><th>BookPrice</th><th>Subject</th></tr>");
    for(model.Book b:bookList){
    	out.println("<tr><td>"+b.getBookId()+"</td><td>"+b.getBookName()+"</td><td>"+b.getBookPrice()+"</td><td>"+b.getSubject()+"</td></tr>");
    
    }
    out.println("</table>");
}
%>
</body>
</html>