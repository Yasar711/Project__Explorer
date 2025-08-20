<%@ page import="com.example.dao.BookDAO,com.example.model.Book" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Add Book</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 40px;
            color: #333;
        }

        h2 {
            color: #333;
        }

        form {
            background-color: #fff;
            padding: 20px;
            border-radius: 6px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            max-width: 400px;
        }

        input[type="text"] {
            width: 100%;
            padding: 8px;
            margin: 8px 0;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        input[type="submit"] {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background-color: #218838;
        }

        a {
            display: inline-block;
            margin-top: 15px;
            color: #007bff;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }

        p {
            margin-top: 15px;
        }
    </style>
</head>
<body>
    <h2>Add Book</h2>
    <form method="post">
        Title: <input type="text" name="title" required><br/>
        Author: <input type="text" name="author" required><br/>
        <input type="submit" value="Save">
    </form>
    <p><a href="index.jsp">Back</a></p>

    <%
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String title = request.getParameter("title");
            String author = request.getParameter("author");
            BookDAO dao = new BookDAO();
            boolean ok = dao.addBook(new Book(title, author, true));
            if (ok) {
    %>
                <p style="color:green">Book added!</p>
    <%
            } else {
    %>
                <p style="color:red">Failed to add book.</p>
    <%
            }
        }
    %>
</body>
</html>