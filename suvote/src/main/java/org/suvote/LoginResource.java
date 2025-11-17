/*
 * package org.suvote;
 * 
 * import jakarta.inject.Inject;
 * import jakarta.persistence.*;
 * import jakarta.ws.rs.*;
 * import jakarta.ws.rs.core.MediaType;
 * import jakarta.ws.rs.core.Response;
 * 
 * import java.io.InputStream;
 * import java.net.URI;
 * import java.net.URLEncoder;
 * import java.nio.charset.StandardCharsets;
 * 
 * @Path("/login")
 * public class LoginResource {
 * 
 * @Inject
 * EntityManager entityManager;
 * 
 * @GET
 * 
 * @Produces(MediaType.TEXT_HTML)
 * public Response displayLoginPage() {
 * String filePath = "META-INF/resources/login.html";
 * try (InputStream inputStream =
 * getClass().getClassLoader().getResourceAsStream(filePath)) {
 * if (inputStream == null) {
 * return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
 * .entity("Login page not found.").build();
 * }
 * String htmlContent = new String(inputStream.readAllBytes());
 * return Response.ok(htmlContent).build();
 * } catch (Exception e) {
 * return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
 * .entity("Unable to load login page: " + e.getMessage()).build();
 * }
 * }
 * 
 * @POST
 * 
 * @Path("/authenticate")
 * 
 * @Consumes(MediaType.APPLICATION_FORM_URLENCODED)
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
 * @GET
 * 
 * @Path("/students/{studentNumber}")
 * 
 * @Produces(MediaType.APPLICATION_JSON)
 * public Response getStudentByNumber(@PathParam("studentNumber") String
 * studentNumber) {
 * try {
 * Query query = entityManager.createNativeQuery(
 * "SELECT first_name, student_no FROM students WHERE student_no = ?");
 * query.setParameter(1, studentNumber);
 * Object[] result = (Object[]) query.getSingleResult();
 * 
 * String jsonResponse = String.format(
 * "{\"firstName\": \"%s\", \"studentNumber\": \"%s\"}",
 * result[0], result[1]);
 * 
 * return Response.ok(jsonResponse).type(MediaType.APPLICATION_JSON).build();
 * } catch (NoResultException e) {
 * return Response.status(Response.Status.NOT_FOUND)
 * .entity("{\"error\": \"Student not found\"}").build();
 * } catch (Exception e) {
 * return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
 * .entity("{\"error\": \"Error retrieving student\"}").build();
 * }
 * }
 * }
 */