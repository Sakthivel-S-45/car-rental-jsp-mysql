package in.kce.wad.dao;

import java.sql.*;
import java.util.*;
import in.kce.wad.model.Rental;
import in.kce.wad.util.DBUtil;

public class RentalDAO {

    public void insert(Rental r) throws Exception {

        Connection con = DBUtil.getConnection();

        String sql = "INSERT INTO rental " +
        "(car_model, days, rate, driver) VALUES (?,?,?,?)";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, r.getCarModel());
        ps.setInt(2, r.getDays());
        ps.setDouble(3, r.getRate());
        ps.setString(4, r.getDriver());

        ps.executeUpdate();

        con.close();
    }

    public List<Rental> getAll() throws Exception {

        List<Rental> list = new ArrayList<>();

        Connection con = DBUtil.getConnection();

        Statement st = con.createStatement();

        ResultSet rs = st.executeQuery(
            "SELECT * FROM rental"
        );

        while(rs.next()) {

            Rental r = new Rental();

            r.setId(rs.getInt("id"));
            r.setCarModel(rs.getString("car_model"));
            r.setDays(rs.getInt("days"));
            r.setRate(rs.getDouble("rate"));
            r.setDriver(rs.getString("driver"));

            list.add(r);
        }

        con.close();

        return list;
    }
}