package addmin;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.UUID;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import com.webapp.DBConnection;

@WebServlet("/ProductServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,
    maxFileSize = 1024 * 1024 * 10,
    maxRequestSize = 1024 * 1024 * 50
)
public class ProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String UPLOAD_DIR = "images/products";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action"); 
        String idStr = request.getParameter("p_id");
        String name = request.getParameter("p_name");
        String category = request.getParameter("p_category");
        String priceStr = request.getParameter("p_price");
        String description = request.getParameter("p_description");

        Part filePart = request.getPart("p_image_file");
        String rawFileName = getFileName(filePart);
        String dbImagePath = request.getParameter("existing_image"); 

        if (rawFileName != null && !rawFileName.isEmpty()) {
            // Fix for absolute paths from some browsers
            String fileName = new File(rawFileName).getName();
            String applicationPath = request.getServletContext().getRealPath("");
            String uploadFilePath = applicationPath + File.separator + UPLOAD_DIR;
            
            File uploadDir = new File(uploadFilePath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            String uniqueFileName = UUID.randomUUID().toString() + "_" + fileName;
            filePart.write(uploadFilePath + File.separator + uniqueFileName);
            dbImagePath = UPLOAD_DIR + "/" + uniqueFileName;
        }

        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            double price = Double.parseDouble(priceStr);
            conn = DBConnection.getConnection();
            
            if ("update".equals(action) && idStr != null) {
                String sql = "UPDATE products SET p_name=?, p_category=?, p_price=?, p_description=?, p_image_url=? WHERE p_id=?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, name);
                pstmt.setString(2, category);
                pstmt.setDouble(3, price);
                pstmt.setString(4, description);
                pstmt.setString(5, dbImagePath);
                pstmt.setInt(6, Integer.parseInt(idStr));
                pstmt.executeUpdate();
                response.sendRedirect("addmin/manage_products.jsp?success=updated");
            } else {
                String sql = "INSERT INTO products (p_name, p_category, p_price, p_description, p_image_url) VALUES (?, ?, ?, ?, ?)";
                pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, name);
                pstmt.setString(2, category);
                pstmt.setDouble(3, price);
                pstmt.setString(4, description);
                pstmt.setString(5, dbImagePath != null ? dbImagePath : "images/products/default.jpg");
                pstmt.executeUpdate();
                response.sendRedirect("addmin/manage_products.jsp?success=added");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("addmin/manage_products.jsp?error=" + e.getMessage());
        } finally {
            closeResources(conn, pstmt);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        String idStr = request.getParameter("id");

        if ("delete".equals(action) && idStr != null) {
            Connection conn = null;
            PreparedStatement pstmt = null;
            try {
                conn = DBConnection.getConnection();
                pstmt = conn.prepareStatement("DELETE FROM products WHERE p_id = ?");
                pstmt.setInt(1, Integer.parseInt(idStr));
                pstmt.executeUpdate();
                // Redirect back with deleted flag for the success message
                response.sendRedirect("addmin/manage_products.jsp?success=deleted");
            } catch (Exception e) {
                response.sendRedirect("addmin/manage_products.jsp?error=delete_failed");
            
            } finally {
                closeResources(conn, pstmt);
            }
        } else {
            response.sendRedirect("addmin/manage_products.jsp");
        }
    }

    private String getFileName(Part part) {
        if (part == null) return null;
        String contentDisp = part.getHeader("content-disposition");
        String[] tokens = contentDisp.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return null;
    }

    private void closeResources(Connection conn, PreparedStatement pstmt) {
        try { if (pstmt != null) pstmt.close(); if (conn != null) conn.close(); } catch (Exception ex) {}
    }
}