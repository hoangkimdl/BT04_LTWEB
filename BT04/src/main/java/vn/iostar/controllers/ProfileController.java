package vn.iostar.controllers;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import vn.iostar.dao.impl.UserDaoImpl;
import vn.iostar.model.User;

@WebServlet("/profile")
@MultipartConfig
public class ProfileController extends HttpServlet {

    public static final String DIR = "uploads";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("user");
        if (user == null) {
            req.setAttribute("error", "Bạn cần đăng nhập để truy cập hồ sơ!");
            req.getRequestDispatcher("/views/login.jsp").forward(req, resp);
            return;
        }

        // check xem có param "edit" không
        String edit = req.getParameter("edit");
        req.setAttribute("editMode", edit != null && edit.equals("true"));

        req.setAttribute("user", user);
        req.getRequestDispatcher("/views/profile.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User user = (User) req.getSession().getAttribute("user");

        String fullname = req.getParameter("fullname");
        String phone = req.getParameter("phone");

        Part filePart = req.getPart("image");
        if (filePart != null && filePart.getSize() > 0) {
            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String appPath = req.getServletContext().getRealPath("");
            String uploadPath = appPath + File.separator + DIR;
            new File(uploadPath).mkdirs();
            filePart.write(uploadPath + File.separator + fileName);
            user.setImage(fileName);
        }

        user.setFullname(fullname);
        user.setPhone(phone);

        new UserDaoImpl().update(user);

        req.getSession().setAttribute("user", user);

        // quay lại trang profile
        resp.sendRedirect(req.getContextPath() + "/profile");
    }
}
