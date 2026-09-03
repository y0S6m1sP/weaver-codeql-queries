package verify.ghsa_hh26_6xwr_ggv7;

import javax.servlet.http.Part;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.multipart.MultipartFile;

class TP1_MultipartFileField {
    private MultipartFile upload;

    public MultipartFile getUpload() {
        return upload;
    }

    public void setUpload(MultipartFile upload) {
        this.upload = upload;
    }
}

@Controller
class TP1_UploadController {
    @PostMapping("/upload")
    public void upload(TP1_MultipartFileField form) {
        System.out.println(form);
    }
}

class TP2_JavaxPartField {
    private Part upload;

    public Part getUpload() {
        return upload;
    }

    public void setUpload(Part upload) {
        this.upload = upload;
    }
}

@Controller
class TP2_UploadController {
    @PostMapping("/upload2")
    public void upload(TP2_JavaxPartField form) {
        System.out.println(form);
    }
}

class TN1_StringField {
    private String name;

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }
}

class TN2_MultipartFileParamNotField {
    public void handle(MultipartFile upload) {
        System.out.println(upload.getOriginalFilename());
    }
}

class TN3_MultipartFileFieldNeverBound {
    private MultipartFile upload;

    public MultipartFile getUpload() {
        return upload;
    }

    public void setUpload(MultipartFile upload) {
        this.upload = upload;
    }
}

class TN3_DirectlyConstructedNotAHandlerParam {
    public void handle() {
        TN3_MultipartFileFieldNeverBound form = new TN3_MultipartFileFieldNeverBound();
        System.out.println(form.getUpload());
    }
}
