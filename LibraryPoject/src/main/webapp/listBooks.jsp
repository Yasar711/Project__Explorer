<%@ page import="java.util.*,com.example.dao.BookDAO,com.example.model.Book" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Books</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7f9;
            color: #333;
            margin: 0;
            padding: 20px;
        }

        h2 {
            text-align: center;
            color: #2c3e50;
        }

        a {
            color: #3498db;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }

        table {
            border-collapse: collapse;
            width: 90%;
            margin: 30px auto;
            background-color: #fff;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #3498db;
            color: white;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        .message-success {
            color: green;
            text-align: center;
        }

        .message-error {
            color: red;
            text-align: center;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-bottom: 20px;
            font-size: 16px;
        }
    </style>
</head>
<body>
<h2>Books</h2>
<p class="back-link"><a href="index.jsp">Back</a></p>

<%
BookDAO dao = new BookDAO();
String action = request.getParameter("action");
String idStr = request.getParameter("id");
if (action != null && idStr != null) {
    try {
        int id = Integer.parseInt(idStr);
        boolean done = false;
        if ("delete".equals(action)) done = dao.deleteBook(id);
        if ("borrow".equals(action)) done = dao.borrowBook(id);
        if ("return".equals(action)) done = dao.returnBook(id);
        if (done) out.println("<p class='message-success'>Action successful.</p>");
        else out.println("<p class='message-error'>Action failed.</p>");
    } catch (Exception e) {
        out.println("<p class='message-error'>Invalid id.</p>");
    }
}
List<Book> books = dao.getAllBooks();
%>

<table>
    <tr>
        <th>ID</th>
        <th>Title</th>
        <th>Author</th>
        <th>Status</th>
        <th>Actions</th>
    </tr>
<%
for (Book b : books) {
%>
    <tr>
        <td><%= b.getId() %></td>
        <td><%= b.getTitle() %></td>
        <td><%= b.getAuthor() %></td>
        <td><%= b.isAvailable() ? "Available" : "Borrowed" %></td>
        <td>
            <a href="listBooks.jsp?action=delete&id=<%=b.getId()%>" onclick="return confirm('Delete this book?')">Delete</a>
            <% if (b.isAvailable()) { %>
                | <a href="listBooks.jsp?action=borrow&id=<%=b.getId()%>">Borrow</a>
            <% } else { %>
                | <a href="listBooks.jsp?action=return&id=<%=b.getId()%>">Return</a>
            <% } %>
        </td>
    </tr>
<%
}
%>
</table>
</body>
</html>