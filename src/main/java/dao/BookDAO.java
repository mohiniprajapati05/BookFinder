package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import dbutil.DBConnection;
import model.Book; 

public class BookDAO {
    public static List<Book> getAllBooksBySubject(String subject) throws SQLException {
        List<Book> bookList = new ArrayList<>();

        String query = "SELECT * FROM allbooks WHERE subject=?";
        try (Connection conn = DBConnection.getConn();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            ps.setString(1, subject);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Book obj = new Book();
                    obj.setBookId(rs.getInt(1));  
                    obj.setBookName(rs.getString(2));
                    obj.setBookPrice(rs.getDouble(3));
                    obj.setSubject(rs.getString(4));
                    bookList.add(obj);
                }
            }
        }
        return bookList;
    }
}

