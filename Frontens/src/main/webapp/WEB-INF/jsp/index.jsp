<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<body>
	<h3 style="color: red">${errormsg }</h3>
	<form action="login" method="get">
		<input type="text" name="username" placeholder="Enter username here">
		<input type="text" name="password" placeholder="Enter password here">
		<input type="submit" value="Login">
	</form>
</body>
</html>