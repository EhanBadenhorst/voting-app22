package org.suvote;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import jakarta.inject.Inject;
import javax.sql.DataSource;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.QueryParam;
import jakarta.ws.rs.core.MediaType;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import jakarta.ws.rs.NotFoundException;
import jakarta.ws.rs.InternalServerErrorException;
import com.fasterxml.jackson.annotation.JsonProperty;

@Path("/SU-vote/settings")
public class SettingsAPI {

    @Inject
    DataSource dataSource;

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Operation(summary = "Get User Settings", description = "Retrieves user settings based on the provided student number.")
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "Successfully retrieved user settings"),
            @ApiResponse(responseCode = "404", description = "User not found"),
            @ApiResponse(responseCode = "500", description = "Internal server error")
    })
    public UserSettings getUserSettings(@QueryParam("student_no") String studentNo) throws SQLException {
        if (studentNo == null || studentNo.isEmpty()) {
            throw new NotFoundException("Student number cannot be null or empty");
        }

        try (Connection conn = dataSource.getConnection()) { // Use injected DataSource
            String sql = "SELECT first_name, surname, student_no, cell_no FROM students WHERE student_no = ?";
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                pstmt.setString(1, studentNo);
                try (ResultSet rs = pstmt.executeQuery()) {
                    if (rs.next()) {
                        UserSettings settings = new UserSettings();
                        settings.setFirstName(rs.getString("first_name"));
                        settings.setSurname(rs.getString("surname"));
                        settings.setStudentNumber(rs.getString("student_no"));
                        settings.setCellNumber(rs.getString("cell_no"));
                        return settings;
                    } else {
                        throw new NotFoundException("User not found");
                    }
                }
            } catch (SQLException e) {
                throw new InternalServerErrorException("Database error", e);
            }
        }
    }

    public static class UserSettings {
        private String firstName;
        private String surname;
        private String studentNo;
        private String cellNo;

        public String getFirstName() {
            return firstName;
        }

        public void setFirstName(String firstName) {
            this.firstName = firstName;
        }

        public String getSurname() {
            return surname;
        }

        public void setSurname(String surname) {
            this.surname = surname;
        }

        public String getStudentNo() {
            return studentNo;
        }

        public void setStudentNumber(String studentNo) {
            this.studentNo = studentNo;
        }

        public String getCellNo() {
            return cellNo;
        }

        public void setCellNumber(String cellNo) {
            this.cellNo = cellNo;
        }
    }
}
