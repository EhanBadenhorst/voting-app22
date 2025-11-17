/*
 * package org.suvote;
 * 
 * import java.net.URI;
 * import java.net.URLEncoder;
 * import java.nio.charset.StandardCharsets;
 * 
 * import jakarta.ws.rs.core.Response;
 * 
 * public class LoginAPI {
 * 
 * public Response authenticate(@FormParam("studentNumber") String
 * studentNumber,
 * 
 * @FormParam("password") String password) {
 * try {
 * Query loginQuery = entityManager.createNativeQuery(
 * "SELECT student_no, first_name FROM students WHERE student_no = ? AND password = ?"
 * );
 * loginQuery.setParameter(1, studentNumber);
 * loginQuery.setParameter(2, password);
 * 
 * Object[] result = (Object[]) loginQuery.getSingleResult();
 * String firstName = (String) result[1];
 * 
 * // Include /api in the redirect
 * String homepageUrl = "/?studentNumber=" + URLEncoder.encode(studentNumber,
 * StandardCharsets.UTF_8)
 * + "&firstName=" + URLEncoder.encode(firstName, StandardCharsets.UTF_8);
 * 
 * return Response.seeOther(URI.create(homepageUrl)).build();
 * 
 * } catch (NoResultException e) {
 * String errorMessage = "Invalid student number or password";
 * return Response
 * .seeOther(URI.create("/login?error=" + URLEncoder.encode(errorMessage,
 * StandardCharsets.UTF_8)))
 * .build();
 * 
 * } catch (Exception e) {
 * String errorMessage = "An error occurred during login";
 * return Response
 * .seeOther(URI.create("/login?error=" + URLEncoder.encode(errorMessage,
 * StandardCharsets.UTF_8)))
 * .build();
 * }
 * }
 * 
 * }
 */