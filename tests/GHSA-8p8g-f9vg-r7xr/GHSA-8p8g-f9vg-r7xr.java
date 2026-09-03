package verify.ghsa_8p8g_f9vg_r7xr;

import retrofit2.Call;
import retrofit2.http.GET;
import retrofit2.http.Path;
import retrofit2.http.Query;

class TP1_EncodedPathParam {
    interface ApiService {
        @GET("/users/{id}")
        Call<Void> getUser(@Path(value = "id", encoded = true) String id);
    }

    public void run(ApiService service) {
        String id = System.getenv("UNTRUST_ID");
        service.getUser(id);
    }
}

class TN1_DefaultEncodedPathParam {
    interface ApiService {
        @GET("/users/{id}")
        Call<Void> getUser(@Path("id") String id);
    }

    public void run(ApiService service) {
        String id = System.getenv("UNTRUST_ID");
        service.getUser(id);
    }
}

class TN2_QueryParamNotPath {
    interface ApiService {
        @GET("/search")
        Call<Void> search(@Query("q") String query);
    }

    public void run(ApiService service) {
        String query = System.getenv("SEARCH_QUERY");
        service.search(query);
    }
}
