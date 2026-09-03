package verify.ghsa_qw69_rqj8_6qw8;

import java.io.IOException;
import java.util.Collection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.Part;
import org.eclipse.jetty.server.Request;

class TP1_JavaxGetParts {
    public void run(HttpServletRequest request) throws IOException, ServletException {
        Collection<Part> parts = request.getParts();
        System.out.println(parts.size());
    }
}

class TP2_JettyRequestGetParts {
    public void run(Request request) throws IOException, ServletException {
        Collection<Part> parts = request.getParts();
        System.out.println(parts.size());
    }
}

@javax.servlet.annotation.MultipartConfig
class TP3_MultipartConfigAnnotation extends javax.servlet.http.HttpServlet {
}

@jakarta.servlet.annotation.MultipartConfig
class TP4_JakartaMultipartConfigAnnotation extends jakarta.servlet.http.HttpServlet {
}

class TP5_JavaxGetParameter {
    public void run(HttpServletRequest request) {
        String field = request.getParameter("field");
        System.out.println(field);
    }
}

class TN1_UnrelatedGetPartsMethod {
    public String[] getParts() {
        return new String[0];
    }

    public void run() {
        String[] parts = getParts();
        System.out.println(parts.length);
    }
}

@WebServlet("/upload")
class TN2_UnrelatedAnnotation extends javax.servlet.http.HttpServlet {
}
