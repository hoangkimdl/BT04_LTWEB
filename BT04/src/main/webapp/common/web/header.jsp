<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<div style="background:#eee; padding:10px; display:flex; justify-content:space-between;">
    <div><h2 style="margin:0;">My Website</h2></div>
    <div>
        <a href="${pageContext.request.contextPath}/">Home</a> |
        <a href="${pageContext.request.contextPath}/login">Login</a> |
        <a href="${pageContext.request.contextPath}/profile">Profile</a> |
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>
</div>
