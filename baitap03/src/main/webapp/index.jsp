<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<meta charset="UTF-8">
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<html>
<head>
  <meta charset="UTF-8">
  <title>Multi-language Demo</title>
</head>
<body>

<%-- Lấy tham số ngôn ngữ từ form --%>
<c:set var="languageCode" value="${param.lang}" />

<%-- Nếu có chọn ngôn ngữ thì lưu vào session --%>
<c:if test="${not empty languageCode}">
  <fmt:setLocale value="${languageCode}" scope="session" />
</c:if>

<%-- Luôn load bundle theo ngôn ngữ trong session --%>
<fmt:setBundle basename="messages" scope="session" />

<!-- Form chọn ngôn ngữ -->
<form method="get" action="index.jsp">
  <fmt:message key="languageMessage" />:
  <input type="radio" name="lang" value="vi"
         <c:if test="${languageCode == 'vi'}">checked</c:if> />
  <fmt:message key="lang_vi" />

  <input type="radio" name="lang" value="en"
         <c:if test="${languageCode == 'en'}">checked</c:if> />
  <fmt:message key="lang_en" />

  <input type="submit" value="<fmt:message key='chooseButton'/>" />
</form>

<hr>

<!-- Form đăng nhập (sẽ đổi ngôn ngữ theo lựa chọn) -->
<form action="login" method="post">
  <table border="0">
    <tr>
      <td><fmt:message key="userName" /></td>
      <td><input type="text" name="txtUserName" /></td>
    </tr>
    <tr>
      <td><fmt:message key="pass" /></td>
      <td><input type="password" name="txtPassword" /></td>
    </tr>
    <tr>
      <td colspan="2">
        <input type="submit" value="<fmt:message key='login' />" />
      </td>
    </tr>
  </table>
</form>

</body>
</html>
