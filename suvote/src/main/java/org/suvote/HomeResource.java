package org.suvote;

import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.QueryParam;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import java.io.InputStream;

@Path("/home")
public class HomeResource {

    @GET
    @Produces(MediaType.TEXT_HTML)
    public Response displayHomePage(@QueryParam("studentNumber") String studentNumber,
            @QueryParam("firstName") String firstName) {
        String filePath = "META-INF/resources/index.html";
        try (InputStream inputStream = getClass().getClassLoader().getResourceAsStream(filePath)) {
            if (inputStream == null) {
                return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
                        .entity("Home page not found.").build();
            }
            String htmlContent = new String(inputStream.readAllBytes());
            return Response.ok(htmlContent).build();
        } catch (Exception e) {
            return Response.status(Response.Status.INTERNAL_SERVER_ERROR)
                    .entity("Unable to load home page: " + e.getMessage()).build();
        }
    }
}