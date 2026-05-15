import java.sql.*;
import java.util.Scanner;

public class NetflixProject {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        String url = "jdbc:mysql://localhost:3306/netflixDB";
        String user = "root";
        String password = "root"; // change if needed

        Connection con;
        try {
            con = DriverManager.getConnection(url, user, password);
            System.out.println("Connected to Database");

            char ch = 'Y';

            while (ch == 'Y') {
                System.out.println("1. Show all records");
                System.out.println("2. Search record");
                System.out.println("3. Add record");
                System.out.println("4. Delete record");
                System.out.println("5. Modify record");

                System.out.print("Enter choice: ");
                int choice = sc.nextInt();

                switch (choice) {

                    case 1:
                        Statement st = con.createStatement();
                        ResultSet rs = st.executeQuery("SELECT * FROM series");

                        while (rs.next()) {
                            System.out.println(
                                    rs.getInt("NID") + " " +
                                    rs.getString("Series_n") + " " +
                                    rs.getInt("Rating"));
                        }
                        break;

                    case 2:
                        System.out.print("Enter ID: ");
                        int id = sc.nextInt();

                        PreparedStatement ps = con.prepareStatement(
                                "SELECT * FROM series WHERE NID=?");
                        ps.setInt(1, id);
                        ResultSet rs2 = ps.executeQuery();

                        if (!rs2.next()) {
                            System.out.println("Record not found");
                        } else {
                            System.out.println(rs2.getString("Series_n"));
                        }
                        break;

                    case 3:
                        System.out.print("Enter ID: ");
                        int nid = sc.nextInt();
                        sc.nextLine();

                        System.out.print("Enter series name: ");
                        String name = sc.nextLine();

                        System.out.print("Enter rating: ");
                        int rating = sc.nextInt();

                        PreparedStatement ps2 = con.prepareStatement(
                                "INSERT INTO series (NID, Series_n, Rating) VALUES (?, ?, ?)");

                        ps2.setInt(1, nid);
                        ps2.setString(2, name);
                        ps2.setInt(3, rating);

                        ps2.executeUpdate();
                        System.out.println("Record Added");
                        break;

                    case 4:
                        System.out.print("Enter ID to delete: ");
                        int del = sc.nextInt();

                        PreparedStatement ps3 = con.prepareStatement(
                                "DELETE FROM series WHERE NID=?");
                        ps3.setInt(1, del);

                        int rows = ps3.executeUpdate();

                        if (rows > 0)
                            System.out.println("Deleted");
                        else
                            System.out.println("Not Found");
                        break;

                    case 5:
                        System.out.print("Enter ID to update: ");
                        int up = sc.nextInt();
                        sc.nextLine();

                        System.out.print("Enter new name: ");
                        String newName = sc.nextLine();

                        PreparedStatement ps4 = con.prepareStatement(
                                "UPDATE series SET Series_n=? WHERE NID=?");

                        ps4.setString(1, newName);
                        ps4.setInt(2, up);

                        ps4.executeUpdate();
                        System.out.println("Updated");
                        break;

                    default:
                        System.out.println("Invalid choice");
                }

                System.out.print("Continue? (Y/N): ");
                ch = sc.next().toUpperCase().charAt(0);
            }

            con.close();

        } catch (Exception e) {
            System.out.println(e);
        }
    }
}