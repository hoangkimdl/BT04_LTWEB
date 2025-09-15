<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Hồ sơ cá nhân</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <style>
        body { background-color: #f0f2f5; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .profile-card { max-width: 700px; margin: 60px auto; padding: 30px 40px; background: #fff; border-radius: 15px; box-shadow: 0 6px 20px rgba(0,0,0,0.1); }
        .profile-card img { border-radius: 50%; object-fit: cover; width: 150px; height: 150px; border: 3px solid #0d6efd; }
        .btn-update { border-radius: 8px; font-size: 1.1rem; }
        .alert { border-radius: 10px; }
        table { margin-top: 30px; }
    </style>
</head>
<body>
<div class="profile-card text-center">
    <h2 class="mb-4">Hồ sơ cá nhân</h2>

    <c:if test="${not empty success}">
        <div class="alert alert-success">${success}</div>
    </c:if>

    <!-- Nếu editMode=true thì hiển thị form update -->
    <c:choose>
        <c:when test="${editMode}">
            <form action="${pageContext.request.contextPath}/profile" method="post" enctype="multipart/form-data">
                <div class="mb-3">
                    <label class="form-label">Họ tên</label>
                    <input type="text" name="fullname" value="${user.fullname}" class="form-control text-center" required/>
                </div>

                <div class="mb-3">
                    <label class="form-label">Số điện thoại</label>
                    <input type="text" name="phone" value="${user.phone}" class="form-control text-center" required/>
                </div>

                <div class="mb-3">
                    <label class="form-label">Ảnh đại diện</label>
                    <input type="file" name="image" class="form-control"/>
                    <c:if test="${not empty user.image}">
                        <div class="mt-3">
                            <img src="${pageContext.request.contextPath}/uploads/${user.image}" alt="Avatar"/>
                        </div>
                    </c:if>
                </div>

                <div class="d-grid mt-4">
                    <button type="submit" class="btn btn-primary btn-lg btn-update">Cập nhật</button>
                </div>
            </form>
        </c:when>

        <c:otherwise>
            <!-- Bảng thông tin user -->
            <div class="mb-3">
                <img src="${pageContext.request.contextPath}/uploads/${user.image}" alt="Avatar"/>
            </div>
            <table class="table table-bordered text-start">
                <tr><th>Họ tên</th><td>${user.fullname}</td></tr>
                <tr><th>Số điện thoại</th><td>${user.phone}</td></tr>
                <tr><th>Username</th><td>${user.username}</td></tr>
            </table>
            <a href="${pageContext.request.contextPath}/profile?edit=true" class="btn btn-warning mt-3">Chỉnh sửa</a>
        </c:otherwise>
    </c:choose>
</div>
</body>
</html>
