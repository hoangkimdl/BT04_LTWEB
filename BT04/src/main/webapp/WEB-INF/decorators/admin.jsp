<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><sitemesh:write property="title"/></title>
</head>
<body>
    <%@ include file="/common/admin/header.jsp" %>
    <%@ include file="/common/admin/left.jsp" %>
    <div style="margin-left:210px; padding:10px; min-height:500px;">
        <sitemesh:write property="body"/>
    </div>
    <%@ include file="/common/admin/footer.jsp" %>
</body>
</html>
