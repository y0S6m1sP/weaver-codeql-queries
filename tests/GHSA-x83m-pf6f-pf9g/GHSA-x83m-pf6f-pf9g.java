package verify.ghsa_x83m_pf6f_pf9g;

import javax.validation.constraints.NotNull;
import org.hibernate.validator.constraints.SafeHtml;

class TP1_SafeHtmlOnField {
    @SafeHtml
    private String comment;

    public String getComment() {
        return comment;
    }
}

class TP2_SafeHtmlOnParameter {
    public void setComment(@SafeHtml String comment) {
        System.out.println(comment);
    }
}

class TN1_NotNullOnField {
    @NotNull
    private String comment;

    public String getComment() {
        return comment;
    }
}
