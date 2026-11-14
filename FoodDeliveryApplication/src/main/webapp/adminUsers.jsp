<%@ page import="java.util.List, com.tap.model.User" %>
<html>
<head><title>Admin - Users</title></head>
<body>

<h2>All Users</h2>

<table border="1" cellpadding="10">
<tr>
    <th>ID</th><th>Name</th><th>Email</th><th>Phone</th>
</tr>

<%
List<User> users = (List<User>) request.getAttribute("users");
for (User u : users) {
%>
<tr>
    <td><%=u.getUserId()%></td>
    <td><%=u.getName()%></td>
    <td><%=u.getEmail()%></td>
    <td><%=u.getPhone()%></td>
</tr>
<% } %>

</table>

<br>
<a href="admin/orders">View Orders</a>
</body>
</html>
