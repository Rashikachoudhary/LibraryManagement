<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
 <%@ page import="java.sql.*" %>
<html>
<head>
<meta charset="UTF-8">
<title>Library Management</title>

<style>
    body {
        background: #1f2d40;
        font-family: Arial, sans-serif;
    }

    .box {
        width: 80%;
        margin: 40px auto;
        background: beige;
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0px 10px 25px rgba(0,0,0,0.15);
    }

    h1 {
        text-align: center;
        color: #1f2d40;
    }

    .menu button {
        padding: 10px 20px;
        margin: 10px;
        background: #00adb5;
        color: white;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        font-size: 15px;
    }

    .menu button:hover {
        background: #028090;
    }

    input {
        padding: 8px;
        width: 100%;
        margin: 5px 0;
        border-radius: 5px;
        border: 1px solid #cbd5e1;
    }

    .form-box {
        margin-top: 20px;
        padding: 15px;
        background: #f8fafc;
        border-radius: 8px;
    }

    table {
        width: 100%;
        margin-top: 20px;
        border-collapse: collapse;
    }

    th {
        background: #1f2d40;
        color: white;
        padding: 10px;
    }

    td {
        padding: 10px;
        border: 1px solid #e2e8f0;
        text-align: center;
    }

    .delete-btn {
        background: red;
        color: white;
        padding: 5px 12px;
        border: none;
        border-radius: 4px;
    }

</style>
</head>

<body>

<div class="box">

<h1>Library Management System</h1>

<div class="menu">
    <form method="post">
        <button name="page" value="add">Add Book</button>
        <button name="page" value="view">View Books</button>
        <button name="page" value="delete">Delete Book</button>
    </form>
</div>

<%
    String db = "library_db";
    String url = "jdbc:mysql://localhost:3306/" + db;
    String user = "root";
    String pass = "Rashika@367";

    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(url, user, pass);

    String pageName = request.getParameter("page");

    // ADD BOOK
    if(request.getParameter("add") != null) {
        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String quantity = request.getParameter("quantity");

        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO books(title, author, quantity) VALUES (?,?,?)"
        );

        ps.setString(1, title);
        ps.setString(2, author);
        ps.setInt(3, Integer.parseInt(quantity));

        ps.executeUpdate();
        out.println("<p style='color:green'>Book Added Successfully</p>");
    }

    // DELETE BOOK
    if(request.getParameter("delete") != null) {
        int id = Integer.parseInt(request.getParameter("id"));

        PreparedStatement dp = con.prepareStatement("DELETE FROM books WHERE id=?");
        dp.setInt(1, id);
        dp.executeUpdate();

        out.println("<p style='color:red'>Book Deleted</p>");
    }
%>

<!-- ADD FORM -->
<% if("add".equals(pageName)) { %>
<div class="form-box">
    <h3>Add Book</h3>
    <form method="post">
        <input type="text" name="title" placeholder="Book Title" required>
        <input type="text" name="author" placeholder="Author Name" required>
        <input type="number" name="quantity" placeholder="Quantity" required>
        <button name="add">Add Book</button>
    </form>
</div>
<% } %>

<!-- VIEW BOOKS -->
<% if("view".equals(pageName)) { %>
<div class="form-box">
    <h3>Book List</h3>

    <table>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Author</th>
            <th>Quantity</th>
        </tr>

        <%
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM books");

            boolean found = false;

            while(rs.next()) {
                found = true;
        %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("title") %></td>
                <td><%= rs.getString("author") %></td>
                <td><%= rs.getInt("quantity") %></td>
            </tr>
        <% }

            if(!found) { %>
            <tr>
                <td colspan="4">No Books Found</td>
            </tr>
        <% } %>
    </table>
</div>
<% } %>

<!-- DELETE BOOK -->
<% if("delete".equals(pageName)) { %>
<div class="form-box">
    <h3>Delete Book</h3>

    <table>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Delete</th>
        </tr>

        <%
            Statement st2 = con.createStatement();
            ResultSet rs2 = st2.executeQuery("SELECT id, title FROM books");

            boolean found2 = false;

            while(rs2.next()) {
                found2 = true;
        %>
            <tr>
                <td><%= rs2.getInt("id") %></td>
                <td><%= rs2.getString("title") %></td>
                <td>
                    <form method="post">
                        <input type="hidden" name="id" value="<%= rs2.getInt("id") %>">
                        <button class="delete-btn" name="delete">Delete</button>
                    </form>
                </td>
            </tr>
        <% }

            if(!found2) { %>
            <tr>
                <td colspan="3">No Books Available</td>
            </tr>
        <% } %>
    </table>
</div>
<% } %>

</div>

</body>
</html>
 